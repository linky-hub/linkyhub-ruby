# frozen_string_literal: true

require_relative "lib/linkyhub/version"

Gem::Specification.new do |s|
  s.name        = "linkyhub"
  s.version     = LinkyHub::VERSION
  s.summary     = "Official Linky Hub SDK for Ruby."
  s.description = "Client for the Linky Hub API (https://linkyhub.net/api/v3)."
  s.authors     = ["Linky Hub"]
  s.homepage    = "https://github.com/linky-hub/linkyhub-ruby"
  s.license     = "MIT"
  s.required_ruby_version = ">= 3.1"
  s.files       = Dir["lib/**/*.rb", "README.md", "LICENSE"]
  s.metadata    = { "source_code_uri" => s.homepage, "documentation_uri" => "https://linkyhub.net/docs/calling-the-api", "rubygems_mfa_required" => "true" }

  s.add_dependency "faraday", ">= 1.0.1", "< 3.0"
  s.add_dependency "faraday-multipart"
  s.add_dependency "marcel"
end
