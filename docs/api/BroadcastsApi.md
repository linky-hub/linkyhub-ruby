# LinkyHubApi::BroadcastsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**broadcasts_cancel**](BroadcastsApi.md#broadcasts_cancel) | **POST** /broadcasts/{broadcastId}/cancel | Stop a broadcast that has not started going out. |
| [**broadcasts_create**](BroadcastsApi.md#broadcasts_create) | **POST** /broadcasts | Draft an email to the creator’s subscribers. Nothing is sent until it is scheduled. |
| [**broadcasts_get**](BroadcastsApi.md#broadcasts_get) | **GET** /broadcasts/{broadcastId} | One email broadcast with its message and delivery counts. |
| [**broadcasts_list**](BroadcastsApi.md#broadcasts_list) | **GET** /broadcasts | Email broadcasts, newest first, with delivery counts. |
| [**broadcasts_schedule**](BroadcastsApi.md#broadcasts_schedule) | **POST** /broadcasts/{broadcastId}/schedule | Send a broadcast now, or at a time. It goes to every subscribed address. |
| [**broadcasts_test**](BroadcastsApi.md#broadcasts_test) | **POST** /broadcasts/{broadcastId}/test | Email a broadcast to the creator’s own address only, marked as a test. |
| [**broadcasts_update**](BroadcastsApi.md#broadcasts_update) | **PATCH** /broadcasts/{broadcastId} | Rewrite a draft broadcast. Cancel a scheduled one first, as the dashboard does. |


## broadcasts_cancel

> Object broadcasts_cancel(broadcast_id, opts)

Stop a broadcast that has not started going out.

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

api_instance = LinkyHubApi::BroadcastsApi.new
broadcast_id = 'broadcast_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Stop a broadcast that has not started going out.
  result = api_instance.broadcasts_cancel(broadcast_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_cancel: #{e}"
end
```

#### Using the broadcasts_cancel_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> broadcasts_cancel_with_http_info(broadcast_id, opts)

```ruby
begin
  # Stop a broadcast that has not started going out.
  data, status_code, headers = api_instance.broadcasts_cancel_with_http_info(broadcast_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_cancel_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **broadcast_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## broadcasts_create

> Object broadcasts_create(broadcasts_create_request, opts)

Draft an email to the creator’s subscribers. Nothing is sent until it is scheduled.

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

api_instance = LinkyHubApi::BroadcastsApi.new
broadcasts_create_request = LinkyHubApi::BroadcastsCreateRequest.new({subject: 'subject_example', body_text: 'body_text_example'}) # BroadcastsCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Draft an email to the creator’s subscribers. Nothing is sent until it is scheduled.
  result = api_instance.broadcasts_create(broadcasts_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_create: #{e}"
end
```

#### Using the broadcasts_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> broadcasts_create_with_http_info(broadcasts_create_request, opts)

```ruby
begin
  # Draft an email to the creator’s subscribers. Nothing is sent until it is scheduled.
  data, status_code, headers = api_instance.broadcasts_create_with_http_info(broadcasts_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **broadcasts_create_request** | [**BroadcastsCreateRequest**](BroadcastsCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## broadcasts_get

> Object broadcasts_get(broadcast_id)

One email broadcast with its message and delivery counts.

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

api_instance = LinkyHubApi::BroadcastsApi.new
broadcast_id = 'broadcast_id_example' # String | 

begin
  # One email broadcast with its message and delivery counts.
  result = api_instance.broadcasts_get(broadcast_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_get: #{e}"
end
```

#### Using the broadcasts_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> broadcasts_get_with_http_info(broadcast_id)

```ruby
begin
  # One email broadcast with its message and delivery counts.
  data, status_code, headers = api_instance.broadcasts_get_with_http_info(broadcast_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **broadcast_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## broadcasts_list

> <PagesList200Response> broadcasts_list

Email broadcasts, newest first, with delivery counts.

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

api_instance = LinkyHubApi::BroadcastsApi.new

begin
  # Email broadcasts, newest first, with delivery counts.
  result = api_instance.broadcasts_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_list: #{e}"
end
```

#### Using the broadcasts_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> broadcasts_list_with_http_info

```ruby
begin
  # Email broadcasts, newest first, with delivery counts.
  data, status_code, headers = api_instance.broadcasts_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_list_with_http_info: #{e}"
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


## broadcasts_schedule

> Object broadcasts_schedule(broadcast_id, broadcasts_schedule_request, opts)

Send a broadcast now, or at a time. It goes to every subscribed address.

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

api_instance = LinkyHubApi::BroadcastsApi.new
broadcast_id = 'broadcast_id_example' # String | 
broadcasts_schedule_request = LinkyHubApi::BroadcastsScheduleRequest.new # BroadcastsScheduleRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Send a broadcast now, or at a time. It goes to every subscribed address.
  result = api_instance.broadcasts_schedule(broadcast_id, broadcasts_schedule_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_schedule: #{e}"
end
```

#### Using the broadcasts_schedule_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> broadcasts_schedule_with_http_info(broadcast_id, broadcasts_schedule_request, opts)

```ruby
begin
  # Send a broadcast now, or at a time. It goes to every subscribed address.
  data, status_code, headers = api_instance.broadcasts_schedule_with_http_info(broadcast_id, broadcasts_schedule_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_schedule_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **broadcast_id** | **String** |  |  |
| **broadcasts_schedule_request** | [**BroadcastsScheduleRequest**](BroadcastsScheduleRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## broadcasts_test

> Object broadcasts_test(broadcast_id, opts)

Email a broadcast to the creator’s own address only, marked as a test.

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

api_instance = LinkyHubApi::BroadcastsApi.new
broadcast_id = 'broadcast_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Email a broadcast to the creator’s own address only, marked as a test.
  result = api_instance.broadcasts_test(broadcast_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_test: #{e}"
end
```

#### Using the broadcasts_test_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> broadcasts_test_with_http_info(broadcast_id, opts)

```ruby
begin
  # Email a broadcast to the creator’s own address only, marked as a test.
  data, status_code, headers = api_instance.broadcasts_test_with_http_info(broadcast_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_test_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **broadcast_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## broadcasts_update

> Object broadcasts_update(broadcast_id, broadcasts_update_request, opts)

Rewrite a draft broadcast. Cancel a scheduled one first, as the dashboard does.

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

api_instance = LinkyHubApi::BroadcastsApi.new
broadcast_id = 'broadcast_id_example' # String | 
broadcasts_update_request = LinkyHubApi::BroadcastsUpdateRequest.new # BroadcastsUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Rewrite a draft broadcast. Cancel a scheduled one first, as the dashboard does.
  result = api_instance.broadcasts_update(broadcast_id, broadcasts_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_update: #{e}"
end
```

#### Using the broadcasts_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> broadcasts_update_with_http_info(broadcast_id, broadcasts_update_request, opts)

```ruby
begin
  # Rewrite a draft broadcast. Cancel a scheduled one first, as the dashboard does.
  data, status_code, headers = api_instance.broadcasts_update_with_http_info(broadcast_id, broadcasts_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BroadcastsApi->broadcasts_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **broadcast_id** | **String** |  |  |
| **broadcasts_update_request** | [**BroadcastsUpdateRequest**](BroadcastsUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

