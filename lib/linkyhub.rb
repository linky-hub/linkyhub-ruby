# frozen_string_literal: true

require "uri"
require "linkyhub_api"
require "linkyhub/version"
require "linkyhub/retry"

# Official Linky Hub SDK for Ruby.
#
#   lh = LinkyHub::Client.new(api_key: "ak_...")
#   page = lh.products.products_list(limit: 50)
#
# Every API group is a method (lh.products, lh.orders, lh.print_on_demand, ...)
# returning the generated LinkyHubApi::*Api class for it.
module LinkyHub
  DEFAULT_BASE_URL = "https://linkyhub.net/api/v3"
  ApiError = LinkyHubApi::ApiError

  class Client
    attr_reader :api_client

    # api_key: a personal API key (ak_...) or an OAuth access token; defaults to ENV["LINKYHUB_API_KEY"].
    # max_retries: retries on 429 and 5xx, honouring Retry-After.
    def initialize(api_key: ENV["LINKYHUB_API_KEY"], base_url: DEFAULT_BASE_URL, max_retries: 3, timeout: 60)
      raise ArgumentError, "Pass api_key: or set LINKYHUB_API_KEY" if api_key.nil? || api_key.empty?

      uri = URI.parse(base_url)
      config = LinkyHubApi::Configuration.new
      config.scheme = uri.scheme
      config.host = uri.port == uri.default_port ? uri.host : "#{uri.host}:#{uri.port}"
      config.base_path = uri.path
      config.access_token = api_key
      config.timeout = timeout
      config.configure_faraday_connection { |conn| conn.use LinkyHub::Retry, max_retries: max_retries }
      yield config if block_given? # e.g. to add Faraday middleware or an adapter
      @api_client = LinkyHubApi::ApiClient.new(config)
      @api_client.user_agent = "linkyhub-ruby/#{VERSION}"
      @apis = {}
    end

    def method_missing(name, *args)
      klass = api_class(name)
      return super unless klass && args.empty?

      @apis[name] ||= klass.new(@api_client)
    end

    def respond_to_missing?(name, include_private = false)
      !api_class(name).nil? || super
    end

    private

    # :print_on_demand -> LinkyHubApi::PrintOnDemandApi
    def api_class(name)
      const = "#{name.to_s.split("_").map(&:capitalize).join}Api"
      LinkyHubApi.const_get(const) if name.to_s.match?(/\A[a-z][a-z_]*\z/) && LinkyHubApi.const_defined?(const)
    end
  end
end
