# LinkyHubApi::SubscribersApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**subscribers_delete**](SubscribersApi.md#subscribers_delete) | **DELETE** /subscribers/{subscriberId} | Remove someone from the email list. |
| [**subscribers_export**](SubscribersApi.md#subscribers_export) | **GET** /subscribers/export | The whole email list as CSV text, oldest first. Paid plans; three a day, shared with the dashboard. |
| [**subscribers_list**](SubscribersApi.md#subscribers_list) | **GET** /subscribers | Email subscribers, 50 a page, optionally searched by email or name. |


## subscribers_delete

> Object subscribers_delete(subscriber_id, opts)

Remove someone from the email list.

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

api_instance = LinkyHubApi::SubscribersApi.new
subscriber_id = 'subscriber_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Remove someone from the email list.
  result = api_instance.subscribers_delete(subscriber_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SubscribersApi->subscribers_delete: #{e}"
end
```

#### Using the subscribers_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> subscribers_delete_with_http_info(subscriber_id, opts)

```ruby
begin
  # Remove someone from the email list.
  data, status_code, headers = api_instance.subscribers_delete_with_http_info(subscriber_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SubscribersApi->subscribers_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **subscriber_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## subscribers_export

> Object subscribers_export

The whole email list as CSV text, oldest first. Paid plans; three a day, shared with the dashboard.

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

api_instance = LinkyHubApi::SubscribersApi.new

begin
  # The whole email list as CSV text, oldest first. Paid plans; three a day, shared with the dashboard.
  result = api_instance.subscribers_export
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SubscribersApi->subscribers_export: #{e}"
end
```

#### Using the subscribers_export_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> subscribers_export_with_http_info

```ruby
begin
  # The whole email list as CSV text, oldest first. Paid plans; three a day, shared with the dashboard.
  data, status_code, headers = api_instance.subscribers_export_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SubscribersApi->subscribers_export_with_http_info: #{e}"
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


## subscribers_list

> <PagesList200Response> subscribers_list(opts)

Email subscribers, 50 a page, optionally searched by email or name.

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

api_instance = LinkyHubApi::SubscribersApi.new
opts = {
  page: 56, # Integer | 
  search: 'search_example' # String | 
}

begin
  # Email subscribers, 50 a page, optionally searched by email or name.
  result = api_instance.subscribers_list(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SubscribersApi->subscribers_list: #{e}"
end
```

#### Using the subscribers_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> subscribers_list_with_http_info(opts)

```ruby
begin
  # Email subscribers, 50 a page, optionally searched by email or name.
  data, status_code, headers = api_instance.subscribers_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SubscribersApi->subscribers_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page** | **Integer** |  | [optional] |
| **search** | **String** |  | [optional] |

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

