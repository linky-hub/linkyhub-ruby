# LinkyHubApi::AiApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**ai_bio**](AiApi.md#ai_bio) | **POST** /ai/bio | Draft bios, calls to action and improvements. Nothing is saved; apply a bio with profile.update. |
| [**ai_optimize**](AiApi.md#ai_optimize) | **POST** /ai/optimize | Review the creator’s page and suggest improvements. Nothing is changed. |


## ai_bio

> Object ai_bio(ai_bio_request)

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

begin
  # Draft bios, calls to action and improvements. Nothing is saved; apply a bio with profile.update.
  result = api_instance.ai_bio(ai_bio_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AiApi->ai_bio: #{e}"
end
```

#### Using the ai_bio_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> ai_bio_with_http_info(ai_bio_request)

```ruby
begin
  # Draft bios, calls to action and improvements. Nothing is saved; apply a bio with profile.update.
  data, status_code, headers = api_instance.ai_bio_with_http_info(ai_bio_request)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## ai_optimize

> Object ai_optimize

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

begin
  # Review the creator’s page and suggest improvements. Nothing is changed.
  result = api_instance.ai_optimize
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AiApi->ai_optimize: #{e}"
end
```

#### Using the ai_optimize_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> ai_optimize_with_http_info

```ruby
begin
  # Review the creator’s page and suggest improvements. Nothing is changed.
  data, status_code, headers = api_instance.ai_optimize_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AiApi->ai_optimize_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

