# LinkyHubApi::HooksApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**hooks_list**](HooksApi.md#hooks_list) | **GET** /hooks | Event subscriptions (REST hooks and Google Sheets) on this account. |
| [**hooks_subscribe**](HooksApi.md#hooks_subscribe) | **POST** /hooks | Subscribe an https URL to events; each delivery is a JSON POST signed with X-Linkyhub-Signature (sha256 HMAC of the body with the returned secret). Answer 410 to unsubscribe. Each event needs its read scope on the key. |
| [**hooks_unsubscribe**](HooksApi.md#hooks_unsubscribe) | **DELETE** /hooks/{hookId} | Remove an event subscription. |


## hooks_list

> <PagesList200Response> hooks_list

Event subscriptions (REST hooks and Google Sheets) on this account.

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

api_instance = LinkyHubApi::HooksApi.new

begin
  # Event subscriptions (REST hooks and Google Sheets) on this account.
  result = api_instance.hooks_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling HooksApi->hooks_list: #{e}"
end
```

#### Using the hooks_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> hooks_list_with_http_info

```ruby
begin
  # Event subscriptions (REST hooks and Google Sheets) on this account.
  data, status_code, headers = api_instance.hooks_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling HooksApi->hooks_list_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## hooks_subscribe

> Object hooks_subscribe(hooks_subscribe_request, opts)

Subscribe an https URL to events; each delivery is a JSON POST signed with X-Linkyhub-Signature (sha256 HMAC of the body with the returned secret). Answer 410 to unsubscribe. Each event needs its read scope on the key.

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

api_instance = LinkyHubApi::HooksApi.new
hooks_subscribe_request = LinkyHubApi::HooksSubscribeRequest.new({url: 'url_example', events: ['order.paid']}) # HooksSubscribeRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Subscribe an https URL to events; each delivery is a JSON POST signed with X-Linkyhub-Signature (sha256 HMAC of the body with the returned secret). Answer 410 to unsubscribe. Each event needs its read scope on the key.
  result = api_instance.hooks_subscribe(hooks_subscribe_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling HooksApi->hooks_subscribe: #{e}"
end
```

#### Using the hooks_subscribe_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> hooks_subscribe_with_http_info(hooks_subscribe_request, opts)

```ruby
begin
  # Subscribe an https URL to events; each delivery is a JSON POST signed with X-Linkyhub-Signature (sha256 HMAC of the body with the returned secret). Answer 410 to unsubscribe. Each event needs its read scope on the key.
  data, status_code, headers = api_instance.hooks_subscribe_with_http_info(hooks_subscribe_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling HooksApi->hooks_subscribe_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **hooks_subscribe_request** | [**HooksSubscribeRequest**](HooksSubscribeRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## hooks_unsubscribe

> Object hooks_unsubscribe(hook_id, opts)

Remove an event subscription.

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

api_instance = LinkyHubApi::HooksApi.new
hook_id = 'hook_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Remove an event subscription.
  result = api_instance.hooks_unsubscribe(hook_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling HooksApi->hooks_unsubscribe: #{e}"
end
```

#### Using the hooks_unsubscribe_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> hooks_unsubscribe_with_http_info(hook_id, opts)

```ruby
begin
  # Remove an event subscription.
  data, status_code, headers = api_instance.hooks_unsubscribe_with_http_info(hook_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling HooksApi->hooks_unsubscribe_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **hook_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

