# LinkyHubApi::OrdersApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**orders_fulfil**](OrdersApi.md#orders_fulfil) | **POST** /orders/{orderId}/fulfil | Mark a paid order fulfilled (shipped), with optional tracking. Calling it again replaces the tracking. |
| [**orders_get**](OrdersApi.md#orders_get) | **GET** /orders/{orderId} | One order. Buyer details only with orders:read_customer. |
| [**orders_grant_downloads**](OrdersApi.md#orders_grant_downloads) | **POST** /orders/{orderId}/grant-downloads | Give a buyer more downloads and a fresh 30-day window. |
| [**orders_list**](OrdersApi.md#orders_list) | **GET** /orders | Sales, newest first. Buyer details only with orders:read_customer. Paginated. |
| [**orders_refund**](OrdersApi.md#orders_refund) | **POST** /orders/{orderId}/refunds | Refund an order in full or in part, on the creator’s own payment account. Requires an Idempotency-Key header; repeating it returns the first refund instead of refunding again. |
| [**orders_refunds**](OrdersApi.md#orders_refunds) | **GET** /orders/{orderId}/refunds | Refunds issued against an order. |
| [**orders_resend_receipt**](OrdersApi.md#orders_resend_receipt) | **POST** /orders/{orderId}/resend-receipt | Email the buyer their receipt again. |


## orders_fulfil

> Object orders_fulfil(order_id, orders_fulfil_request, opts)

Mark a paid order fulfilled (shipped), with optional tracking. Calling it again replaces the tracking.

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

api_instance = LinkyHubApi::OrdersApi.new
order_id = 'order_id_example' # String | 
orders_fulfil_request = LinkyHubApi::OrdersFulfilRequest.new # OrdersFulfilRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Mark a paid order fulfilled (shipped), with optional tracking. Calling it again replaces the tracking.
  result = api_instance.orders_fulfil(order_id, orders_fulfil_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_fulfil: #{e}"
end
```

#### Using the orders_fulfil_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> orders_fulfil_with_http_info(order_id, orders_fulfil_request, opts)

```ruby
begin
  # Mark a paid order fulfilled (shipped), with optional tracking. Calling it again replaces the tracking.
  data, status_code, headers = api_instance.orders_fulfil_with_http_info(order_id, orders_fulfil_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_fulfil_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **order_id** | **String** |  |  |
| **orders_fulfil_request** | [**OrdersFulfilRequest**](OrdersFulfilRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## orders_get

> Object orders_get(order_id)

One order. Buyer details only with orders:read_customer.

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

api_instance = LinkyHubApi::OrdersApi.new
order_id = 'order_id_example' # String | 

begin
  # One order. Buyer details only with orders:read_customer.
  result = api_instance.orders_get(order_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_get: #{e}"
end
```

#### Using the orders_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> orders_get_with_http_info(order_id)

```ruby
begin
  # One order. Buyer details only with orders:read_customer.
  data, status_code, headers = api_instance.orders_get_with_http_info(order_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **order_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## orders_grant_downloads

> Object orders_grant_downloads(order_id, orders_grant_downloads_request, opts)

Give a buyer more downloads and a fresh 30-day window.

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

api_instance = LinkyHubApi::OrdersApi.new
order_id = 'order_id_example' # String | 
orders_grant_downloads_request = LinkyHubApi::OrdersGrantDownloadsRequest.new # OrdersGrantDownloadsRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Give a buyer more downloads and a fresh 30-day window.
  result = api_instance.orders_grant_downloads(order_id, orders_grant_downloads_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_grant_downloads: #{e}"
end
```

#### Using the orders_grant_downloads_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> orders_grant_downloads_with_http_info(order_id, orders_grant_downloads_request, opts)

```ruby
begin
  # Give a buyer more downloads and a fresh 30-day window.
  data, status_code, headers = api_instance.orders_grant_downloads_with_http_info(order_id, orders_grant_downloads_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_grant_downloads_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **order_id** | **String** |  |  |
| **orders_grant_downloads_request** | [**OrdersGrantDownloadsRequest**](OrdersGrantDownloadsRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## orders_list

> <PagesList200Response> orders_list(opts)

Sales, newest first. Buyer details only with orders:read_customer. Paginated.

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

api_instance = LinkyHubApi::OrdersApi.new
opts = {
  status: 'PENDING', # String | 
  product_id: 'product_id_example', # String | 
  since: Time.parse('2013-10-20T19:20:30+01:00'), # Time | 
  updated_since: Time.parse('2013-10-20T19:20:30+01:00'), # Time | 
  limit: 56, # Integer | 
  cursor: 'cursor_example' # String | 
}

begin
  # Sales, newest first. Buyer details only with orders:read_customer. Paginated.
  result = api_instance.orders_list(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_list: #{e}"
end
```

#### Using the orders_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> orders_list_with_http_info(opts)

```ruby
begin
  # Sales, newest first. Buyer details only with orders:read_customer. Paginated.
  data, status_code, headers = api_instance.orders_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **product_id** | **String** |  | [optional] |
| **since** | **Time** |  | [optional] |
| **updated_since** | **Time** |  | [optional] |
| **limit** | **Integer** |  | [optional] |
| **cursor** | **String** |  | [optional] |

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## orders_refund

> Object orders_refund(order_id, idempotency_key, orders_refund_request)

Refund an order in full or in part, on the creator’s own payment account. Requires an Idempotency-Key header; repeating it returns the first refund instead of refunding again.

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

api_instance = LinkyHubApi::OrdersApi.new
order_id = 'order_id_example' # String | 
idempotency_key = 'idempotency_key_example' # String | 
orders_refund_request = LinkyHubApi::OrdersRefundRequest.new # OrdersRefundRequest | 

begin
  # Refund an order in full or in part, on the creator’s own payment account. Requires an Idempotency-Key header; repeating it returns the first refund instead of refunding again.
  result = api_instance.orders_refund(order_id, idempotency_key, orders_refund_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_refund: #{e}"
end
```

#### Using the orders_refund_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> orders_refund_with_http_info(order_id, idempotency_key, orders_refund_request)

```ruby
begin
  # Refund an order in full or in part, on the creator’s own payment account. Requires an Idempotency-Key header; repeating it returns the first refund instead of refunding again.
  data, status_code, headers = api_instance.orders_refund_with_http_info(order_id, idempotency_key, orders_refund_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_refund_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **order_id** | **String** |  |  |
| **idempotency_key** | **String** |  |  |
| **orders_refund_request** | [**OrdersRefundRequest**](OrdersRefundRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## orders_refunds

> Object orders_refunds(order_id)

Refunds issued against an order.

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

api_instance = LinkyHubApi::OrdersApi.new
order_id = 'order_id_example' # String | 

begin
  # Refunds issued against an order.
  result = api_instance.orders_refunds(order_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_refunds: #{e}"
end
```

#### Using the orders_refunds_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> orders_refunds_with_http_info(order_id)

```ruby
begin
  # Refunds issued against an order.
  data, status_code, headers = api_instance.orders_refunds_with_http_info(order_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_refunds_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **order_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## orders_resend_receipt

> Object orders_resend_receipt(order_id, opts)

Email the buyer their receipt again.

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

api_instance = LinkyHubApi::OrdersApi.new
order_id = 'order_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Email the buyer their receipt again.
  result = api_instance.orders_resend_receipt(order_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_resend_receipt: #{e}"
end
```

#### Using the orders_resend_receipt_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> orders_resend_receipt_with_http_info(order_id, opts)

```ruby
begin
  # Email the buyer their receipt again.
  data, status_code, headers = api_instance.orders_resend_receipt_with_http_info(order_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling OrdersApi->orders_resend_receipt_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **order_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

