# LinkyHubApi::AiApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**ai_bio**](AiApi.md#ai_bio) | **POST** /ai/bio | Draft bios, calls to action and improvements. Nothing is saved; apply a bio with profile.update. |
| [**ai_optimize**](AiApi.md#ai_optimize) | **POST** /ai/optimize | Review the creator’s page and suggest improvements. Nothing is changed. |


## ai_bio

> Object ai_bio(ai_bio_request, opts)

Draft bios, calls to action and improvements. Nothing is saved; apply a bio with profile.update.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure OAuth2 access token for authorization: atlas
  config.access_token = 'YOUR ACCESS TOKEN'
end

api_instance = LinkyHubApi::AiApi.new
ai_bio_request = LinkyHubApi::AiBioRequest.new({name: 'name_example', industry: 'industry_example', audience: 'audience_example', tone: 'professional'}) # AiBioRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Draft bios, calls to action and improvements. Nothing is saved; apply a bio with profile.update.
  result = api_instance.ai_bio(ai_bio_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AiApi->ai_bio: #{e}"
end
```

#### Using the ai_bio_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> ai_bio_with_http_info(ai_bio_request, opts)

```ruby
begin
  # Draft bios, calls to action and improvements. Nothing is saved; apply a bio with profile.update.
  data, status_code, headers = api_instance.ai_bio_with_http_info(ai_bio_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AiApi->ai_bio_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ai_bio_request** | [**AiBioRequest**](AiBioRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## ai_optimize

> Object ai_optimize(opts)

Review the creator’s page and suggest improvements. Nothing is changed.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure OAuth2 access token for authorization: atlas
  config.access_token = 'YOUR ACCESS TOKEN'
end

api_instance = LinkyHubApi::AiApi.new
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Review the creator’s page and suggest improvements. Nothing is changed.
  result = api_instance.ai_optimize(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AiApi->ai_optimize: #{e}"
end
```

#### Using the ai_optimize_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> ai_optimize_with_http_info(opts)

```ruby
begin
  # Review the creator’s page and suggest improvements. Nothing is changed.
  data, status_code, headers = api_instance.ai_optimize_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AiApi->ai_optimize_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

