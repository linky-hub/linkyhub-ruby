# LinkyHubApi::InstallationsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**installations_delete**](InstallationsApi.md#installations_delete) | **DELETE** /installations/{appId} | Disconnect an app: its consent and every token it holds are revoked. Personal API keys only. |
| [**installations_list**](InstallationsApi.md#installations_list) | **GET** /installations | Apps the creator has connected. Personal API keys only. |


## installations_delete

> Object installations_delete(app_id, opts)

Disconnect an app: its consent and every token it holds are revoked. Personal API keys only.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::InstallationsApi.new
app_id = 'app_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Disconnect an app: its consent and every token it holds are revoked. Personal API keys only.
  result = api_instance.installations_delete(app_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InstallationsApi->installations_delete: #{e}"
end
```

#### Using the installations_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> installations_delete_with_http_info(app_id, opts)

```ruby
begin
  # Disconnect an app: its consent and every token it holds are revoked. Personal API keys only.
  data, status_code, headers = api_instance.installations_delete_with_http_info(app_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InstallationsApi->installations_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## installations_list

> <PagesList200Response> installations_list

Apps the creator has connected. Personal API keys only.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::InstallationsApi.new

begin
  # Apps the creator has connected. Personal API keys only.
  result = api_instance.installations_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InstallationsApi->installations_list: #{e}"
end
```

#### Using the installations_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> installations_list_with_http_info

```ruby
begin
  # Apps the creator has connected. Personal API keys only.
  data, status_code, headers = api_instance.installations_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InstallationsApi->installations_list_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

