# frozen_string_literal: true

require "minitest/autorun"
require "linkyhub"

class ClientTest < Minitest::Test
  PAGE = '{"data":[],"nextCursor":null}'

  def client(stubs, **opts)
    LinkyHub::Client.new(api_key: "ak_test", **opts) do |c|
      c.configure_faraday_connection { |conn| conn.adapter :test, stubs }
    end
  end

  def json(status, body = PAGE, headers = {})
    [status, { "Content-Type" => "application/json" }.merge(headers), body]
  end

  def test_lists_products_with_bearer_and_base_url
    seen = nil
    stubs = Faraday::Adapter::Test::Stubs.new do |s|
      s.get("/v9/products") { |env| seen = env; json(200) }
    end
    page = client(stubs, base_url: "http://example.test:8080/v9").products.products_list(limit: 5)
    assert_equal [], page.data
    assert_nil page.next_cursor
    assert_equal "http://example.test:8080/v9/products?limit=5", seen.url.to_s
    assert_equal "Bearer ak_test", seen.request_headers["Authorization"]
    assert_equal "linkyhub-ruby/#{LinkyHub::VERSION}", seen.request_headers["User-Agent"]
  end

  def test_retries_429_and_5xx
    replies = [json(429, "{}", "Retry-After" => "0"), json(503, "{}", "Retry-After" => "0"), json(200)]
    calls = 0
    stubs = Faraday::Adapter::Test::Stubs.new { |s| s.get("/api/v3/products") { calls += 1; replies.shift } }
    client(stubs).products.products_list
    assert_equal 3, calls
  end

  def test_gives_up_after_max_retries
    calls = 0
    stubs = Faraday::Adapter::Test::Stubs.new do |s|
      s.get("/api/v3/products") { calls += 1; json(500, '{"error":"server_error"}', "Retry-After" => "0") }
    end
    err = assert_raises(LinkyHub::ApiError) { client(stubs, max_retries: 1).products.products_list }
    assert_equal 500, err.code
    assert_equal 2, calls
  end

  def test_delay
    assert_equal 2, LinkyHub::Retry.delay(0, "2")
    assert_equal 1.0, LinkyHub::Retry.delay(1, nil)
  end

  def test_groups
    lh = LinkyHub::Client.new(api_key: "ak")
    assert_kind_of LinkyHubApi::PrintOnDemandApi, lh.print_on_demand
    assert lh.respond_to?(:orders)
    assert_raises(NoMethodError) { lh.nope }
  end

  def test_requires_key
    assert_raises(ArgumentError) { LinkyHub::Client.new(api_key: nil) }
  end
end
