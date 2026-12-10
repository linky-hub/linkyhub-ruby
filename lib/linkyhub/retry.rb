# frozen_string_literal: true

require "faraday"
require "time"

module LinkyHub
  # Faraday middleware: retries 429 and 5xx answers, waiting for Retry-After when given.
  class Retry < Faraday::Middleware
    STATUSES = [429, 500, 502, 503, 504].freeze

    def initialize(app, max_retries: 3, sleeper: Kernel.method(:sleep))
      super(app)
      @max_retries = max_retries
      @sleeper = sleeper
    end

    def call(env)
      body = env.body
      attempt = 0
      loop do
        env.body = body
        response = @app.call(env)
        return response if attempt >= @max_retries || !STATUSES.include?(response.status)

        @sleeper.call(self.class.delay(attempt, response.headers["retry-after"]))
        attempt += 1
      end
    end

    def self.delay(attempt, retry_after)
      return retry_after.to_i if retry_after.to_s.match?(/\A\d+\z/)
      return [Time.httpdate(retry_after) - Time.now, 0].max if retry_after

      0.5 * (2**attempt)
    rescue ArgumentError
      0.5 * (2**attempt)
    end
  end
end
