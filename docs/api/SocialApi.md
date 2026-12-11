# LinkyHubApi::SocialApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**social_connect**](SocialApi.md#social_connect) | **POST** /social/accounts | Connect a public profile by handle. It is synced once straight away; a handle that never resolves is refused. |
| [**social_disconnect**](SocialApi.md#social_disconnect) | **DELETE** /social/accounts/{accountId} | Remove a connected account and its synced posts. |
| [**social_list**](SocialApi.md#social_list) | **GET** /social/accounts | Public profiles the creator has connected, with follower counts and sync state. |
| [**social_sync**](SocialApi.md#social_sync) | **POST** /social/accounts/{accountId}/sync | Refresh a connected account now. It also refreshes hourly on its own. |


## social_connect

> Object social_connect(social_connect_request, opts)

Connect a public profile by handle. It is synced once straight away; a handle that never resolves is refused.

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

api_instance = LinkyHubApi::SocialApi.new
social_connect_request = LinkyHubApi::SocialConnectRequest.new({platform: 'BLUESKY', handle: 'handle_example'}) # SocialConnectRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Connect a public profile by handle. It is synced once straight away; a handle that never resolves is refused.
  result = api_instance.social_connect(social_connect_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SocialApi->social_connect: #{e}"
end
```

#### Using the social_connect_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> social_connect_with_http_info(social_connect_request, opts)

```ruby
begin
  # Connect a public profile by handle. It is synced once straight away; a handle that never resolves is refused.
  data, status_code, headers = api_instance.social_connect_with_http_info(social_connect_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SocialApi->social_connect_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **social_connect_request** | [**SocialConnectRequest**](SocialConnectRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## social_disconnect

> Object social_disconnect(account_id, opts)

Remove a connected account and its synced posts.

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

api_instance = LinkyHubApi::SocialApi.new
account_id = 'account_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Remove a connected account and its synced posts.
  result = api_instance.social_disconnect(account_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SocialApi->social_disconnect: #{e}"
end
```

#### Using the social_disconnect_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> social_disconnect_with_http_info(account_id, opts)

```ruby
begin
  # Remove a connected account and its synced posts.
  data, status_code, headers = api_instance.social_disconnect_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SocialApi->social_disconnect_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## social_list

> <PagesList200Response> social_list

Public profiles the creator has connected, with follower counts and sync state.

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

api_instance = LinkyHubApi::SocialApi.new

begin
  # Public profiles the creator has connected, with follower counts and sync state.
  result = api_instance.social_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SocialApi->social_list: #{e}"
end
```

#### Using the social_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> social_list_with_http_info

```ruby
begin
  # Public profiles the creator has connected, with follower counts and sync state.
  data, status_code, headers = api_instance.social_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SocialApi->social_list_with_http_info: #{e}"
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


## social_sync

> Object social_sync(account_id, opts)

Refresh a connected account now. It also refreshes hourly on its own.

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

api_instance = LinkyHubApi::SocialApi.new
account_id = 'account_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Refresh a connected account now. It also refreshes hourly on its own.
  result = api_instance.social_sync(account_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SocialApi->social_sync: #{e}"
end
```

#### Using the social_sync_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> social_sync_with_http_info(account_id, opts)

```ruby
begin
  # Refresh a connected account now. It also refreshes hourly on its own.
  data, status_code, headers = api_instance.social_sync_with_http_info(account_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SocialApi->social_sync_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **account_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

