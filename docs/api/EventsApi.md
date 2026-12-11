# LinkyHubApi::EventsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**events_cancel**](EventsApi.md#events_cancel) | **POST** /events/{eventId}/cancel | Mark an event cancelled. Use this instead of delete once people have registered. |
| [**events_create**](EventsApi.md#events_create) | **POST** /events | Create an event. Drafts are private until published. |
| [**events_delete**](EventsApi.md#events_delete) | **DELETE** /events/{eventId} | Delete an event. |
| [**events_get**](EventsApi.md#events_get) | **GET** /events/{eventId} | One event. |
| [**events_list**](EventsApi.md#events_list) | **GET** /events | Events with dates, capacity and how many registered. |
| [**events_registrations**](EventsApi.md#events_registrations) | **GET** /events/{eventId}/registrations | Who registered for an event, and who has been checked in. |
| [**events_status**](EventsApi.md#events_status) | **PUT** /events/{eventId}/status | Publish, go live, end or cancel an event, without resending its details. |
| [**events_update**](EventsApi.md#events_update) | **PUT** /events/{eventId} | Replace an event’s details. Registrants see the change immediately. |


## events_cancel

> Object events_cancel(event_id, opts)

Mark an event cancelled. Use this instead of delete once people have registered.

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

api_instance = LinkyHubApi::EventsApi.new
event_id = 'event_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Mark an event cancelled. Use this instead of delete once people have registered.
  result = api_instance.events_cancel(event_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_cancel: #{e}"
end
```

#### Using the events_cancel_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> events_cancel_with_http_info(event_id, opts)

```ruby
begin
  # Mark an event cancelled. Use this instead of delete once people have registered.
  data, status_code, headers = api_instance.events_cancel_with_http_info(event_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_cancel_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **event_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## events_create

> Object events_create(events_create_request, opts)

Create an event. Drafts are private until published.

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

api_instance = LinkyHubApi::EventsApi.new
events_create_request = LinkyHubApi::EventsCreateRequest.new({title: 'title_example', slug: 'slug_example', starts_at: Time.now, ends_at: Time.now, timezone: 'timezone_example'}) # EventsCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Create an event. Drafts are private until published.
  result = api_instance.events_create(events_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_create: #{e}"
end
```

#### Using the events_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> events_create_with_http_info(events_create_request, opts)

```ruby
begin
  # Create an event. Drafts are private until published.
  data, status_code, headers = api_instance.events_create_with_http_info(events_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **events_create_request** | [**EventsCreateRequest**](EventsCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## events_delete

> Object events_delete(event_id, opts)

Delete an event.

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

api_instance = LinkyHubApi::EventsApi.new
event_id = 'event_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Delete an event.
  result = api_instance.events_delete(event_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_delete: #{e}"
end
```

#### Using the events_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> events_delete_with_http_info(event_id, opts)

```ruby
begin
  # Delete an event.
  data, status_code, headers = api_instance.events_delete_with_http_info(event_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **event_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## events_get

> Object events_get(event_id)

One event.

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

api_instance = LinkyHubApi::EventsApi.new
event_id = 'event_id_example' # String | 

begin
  # One event.
  result = api_instance.events_get(event_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_get: #{e}"
end
```

#### Using the events_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> events_get_with_http_info(event_id)

```ruby
begin
  # One event.
  data, status_code, headers = api_instance.events_get_with_http_info(event_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **event_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## events_list

> <PagesList200Response> events_list

Events with dates, capacity and how many registered.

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

api_instance = LinkyHubApi::EventsApi.new

begin
  # Events with dates, capacity and how many registered.
  result = api_instance.events_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_list: #{e}"
end
```

#### Using the events_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> events_list_with_http_info

```ruby
begin
  # Events with dates, capacity and how many registered.
  data, status_code, headers = api_instance.events_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_list_with_http_info: #{e}"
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


## events_registrations

> Object events_registrations(event_id)

Who registered for an event, and who has been checked in.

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

api_instance = LinkyHubApi::EventsApi.new
event_id = 'event_id_example' # String | 

begin
  # Who registered for an event, and who has been checked in.
  result = api_instance.events_registrations(event_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_registrations: #{e}"
end
```

#### Using the events_registrations_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> events_registrations_with_http_info(event_id)

```ruby
begin
  # Who registered for an event, and who has been checked in.
  data, status_code, headers = api_instance.events_registrations_with_http_info(event_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_registrations_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **event_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## events_status

> Object events_status(event_id, events_status_request, opts)

Publish, go live, end or cancel an event, without resending its details.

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

api_instance = LinkyHubApi::EventsApi.new
event_id = 'event_id_example' # String | 
events_status_request = LinkyHubApi::EventsStatusRequest.new({status: 'DRAFT'}) # EventsStatusRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Publish, go live, end or cancel an event, without resending its details.
  result = api_instance.events_status(event_id, events_status_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_status: #{e}"
end
```

#### Using the events_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> events_status_with_http_info(event_id, events_status_request, opts)

```ruby
begin
  # Publish, go live, end or cancel an event, without resending its details.
  data, status_code, headers = api_instance.events_status_with_http_info(event_id, events_status_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **event_id** | **String** |  |  |
| **events_status_request** | [**EventsStatusRequest**](EventsStatusRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## events_update

> Object events_update(event_id, events_create_request, opts)

Replace an event’s details. Registrants see the change immediately.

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

api_instance = LinkyHubApi::EventsApi.new
event_id = 'event_id_example' # String | 
events_create_request = LinkyHubApi::EventsCreateRequest.new({title: 'title_example', slug: 'slug_example', starts_at: Time.now, ends_at: Time.now, timezone: 'timezone_example'}) # EventsCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Replace an event’s details. Registrants see the change immediately.
  result = api_instance.events_update(event_id, events_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_update: #{e}"
end
```

#### Using the events_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> events_update_with_http_info(event_id, events_create_request, opts)

```ruby
begin
  # Replace an event’s details. Registrants see the change immediately.
  data, status_code, headers = api_instance.events_update_with_http_info(event_id, events_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling EventsApi->events_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **event_id** | **String** |  |  |
| **events_create_request** | [**EventsCreateRequest**](EventsCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

