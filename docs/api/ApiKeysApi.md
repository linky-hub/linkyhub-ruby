# LinkyHubApi::ApiKeysApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**api_keys_list**](ApiKeysApi.md#api_keys_list) | **GET** /api-keys | The creator’s live personal API keys, never their secrets. Creating keys stays in the dashboard. |
| [**api_keys_revoke**](ApiKeysApi.md#api_keys_revoke) | **DELETE** /api-keys/{keyId} | Revoke a personal API key, including the one making the call. |


## api_keys_list

> <PagesList200Response> api_keys_list

The creator’s live personal API keys, never their secrets. Creating keys stays in the dashboard.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::ApiKeysApi.new

begin
  # The creator’s live personal API keys, never their secrets. Creating keys stays in the dashboard.
  result = api_instance.api_keys_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ApiKeysApi->api_keys_list: #{e}"
end
```

#### Using the api_keys_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> api_keys_list_with_http_info

```ruby
begin
  # The creator’s live personal API keys, never their secrets. Creating keys stays in the dashboard.
  data, status_code, headers = api_instance.api_keys_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ApiKeysApi->api_keys_list_with_http_info: #{e}"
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


## api_keys_revoke

> Object api_keys_revoke(key_id, opts)

Revoke a personal API key, including the one making the call.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::ApiKeysApi.new
key_id = 'key_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Revoke a personal API key, including the one making the call.
  result = api_instance.api_keys_revoke(key_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ApiKeysApi->api_keys_revoke: #{e}"
end
```

#### Using the api_keys_revoke_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> api_keys_revoke_with_http_info(key_id, opts)

```ruby
begin
  # Revoke a personal API key, including the one making the call.
  data, status_code, headers = api_instance.api_keys_revoke_with_http_info(key_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ApiKeysApi->api_keys_revoke_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

