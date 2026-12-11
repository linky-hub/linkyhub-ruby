# LinkyHubApi::DefaultApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**webhook_event_registration**](DefaultApi.md#webhook_event_registration) | **POST** /event.registration | Delivered by Atlas as &#x60;event.registration&#x60; to apps granted events:read. |
| [**webhook_inventory_low**](DefaultApi.md#webhook_inventory_low) | **POST** /inventory.low | Delivered by Atlas as &#x60;inventory.low&#x60; to apps granted products:read. |
| [**webhook_link_clicked**](DefaultApi.md#webhook_link_clicked) | **POST** /link.clicked | Delivered by Atlas as &#x60;link.clicked&#x60; to apps granted analytics:read. |
| [**webhook_order_fulfilled**](DefaultApi.md#webhook_order_fulfilled) | **POST** /order.fulfilled | Delivered by Atlas as &#x60;order.fulfilled&#x60; to apps granted orders:read. |
| [**webhook_order_paid**](DefaultApi.md#webhook_order_paid) | **POST** /order.paid | Delivered by Atlas as &#x60;order.paid&#x60; to apps granted orders:read. |
| [**webhook_order_refunded**](DefaultApi.md#webhook_order_refunded) | **POST** /order.refunded | Delivered by Atlas as &#x60;order.refunded&#x60; to apps granted orders:read. |
| [**webhook_product_updated**](DefaultApi.md#webhook_product_updated) | **POST** /product.updated | Delivered by Atlas as &#x60;product.updated&#x60; to apps granted products:read. |
| [**webhook_subscriber_created**](DefaultApi.md#webhook_subscriber_created) | **POST** /subscriber.created | Delivered by Atlas as &#x60;subscriber.created&#x60; to apps granted audience:read. |


## webhook_event_registration

> webhook_event_registration(opts)

Delivered by Atlas as `event.registration` to apps granted events:read.

### Examples

```ruby
require 'time'
require 'linkyhub_api'

api_instance = LinkyHubApi::DefaultApi.new
opts = {
  webhook_order_paid_request:  # WebhookOrderPaidRequest | 
}

begin
  # Delivered by Atlas as `event.registration` to apps granted events:read.
  api_instance.webhook_event_registration(opts)
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_event_registration: #{e}"
end
```

#### Using the webhook_event_registration_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> webhook_event_registration_with_http_info(opts)

```ruby
begin
  # Delivered by Atlas as `event.registration` to apps granted events:read.
  data, status_code, headers = api_instance.webhook_event_registration_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_event_registration_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_order_paid_request** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: Not defined


## webhook_inventory_low

> webhook_inventory_low(opts)

Delivered by Atlas as `inventory.low` to apps granted products:read.

### Examples

```ruby
require 'time'
require 'linkyhub_api'

api_instance = LinkyHubApi::DefaultApi.new
opts = {
  webhook_order_paid_request:  # WebhookOrderPaidRequest | 
}

begin
  # Delivered by Atlas as `inventory.low` to apps granted products:read.
  api_instance.webhook_inventory_low(opts)
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_inventory_low: #{e}"
end
```

#### Using the webhook_inventory_low_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> webhook_inventory_low_with_http_info(opts)

```ruby
begin
  # Delivered by Atlas as `inventory.low` to apps granted products:read.
  data, status_code, headers = api_instance.webhook_inventory_low_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_inventory_low_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_order_paid_request** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: Not defined


## webhook_link_clicked

> webhook_link_clicked(opts)

Delivered by Atlas as `link.clicked` to apps granted analytics:read.

### Examples

```ruby
require 'time'
require 'linkyhub_api'

api_instance = LinkyHubApi::DefaultApi.new
opts = {
  webhook_order_paid_request:  # WebhookOrderPaidRequest | 
}

begin
  # Delivered by Atlas as `link.clicked` to apps granted analytics:read.
  api_instance.webhook_link_clicked(opts)
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_link_clicked: #{e}"
end
```

#### Using the webhook_link_clicked_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> webhook_link_clicked_with_http_info(opts)

```ruby
begin
  # Delivered by Atlas as `link.clicked` to apps granted analytics:read.
  data, status_code, headers = api_instance.webhook_link_clicked_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_link_clicked_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_order_paid_request** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: Not defined


## webhook_order_fulfilled

> webhook_order_fulfilled(opts)

Delivered by Atlas as `order.fulfilled` to apps granted orders:read.

### Examples

```ruby
require 'time'
require 'linkyhub_api'

api_instance = LinkyHubApi::DefaultApi.new
opts = {
  webhook_order_paid_request:  # WebhookOrderPaidRequest | 
}

begin
  # Delivered by Atlas as `order.fulfilled` to apps granted orders:read.
  api_instance.webhook_order_fulfilled(opts)
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_order_fulfilled: #{e}"
end
```

#### Using the webhook_order_fulfilled_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> webhook_order_fulfilled_with_http_info(opts)

```ruby
begin
  # Delivered by Atlas as `order.fulfilled` to apps granted orders:read.
  data, status_code, headers = api_instance.webhook_order_fulfilled_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_order_fulfilled_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_order_paid_request** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: Not defined


## webhook_order_paid

> webhook_order_paid(opts)

Delivered by Atlas as `order.paid` to apps granted orders:read.

### Examples

```ruby
require 'time'
require 'linkyhub_api'

api_instance = LinkyHubApi::DefaultApi.new
opts = {
  webhook_order_paid_request:  # WebhookOrderPaidRequest | 
}

begin
  # Delivered by Atlas as `order.paid` to apps granted orders:read.
  api_instance.webhook_order_paid(opts)
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_order_paid: #{e}"
end
```

#### Using the webhook_order_paid_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> webhook_order_paid_with_http_info(opts)

```ruby
begin
  # Delivered by Atlas as `order.paid` to apps granted orders:read.
  data, status_code, headers = api_instance.webhook_order_paid_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_order_paid_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_order_paid_request** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: Not defined


## webhook_order_refunded

> webhook_order_refunded(opts)

Delivered by Atlas as `order.refunded` to apps granted orders:read.

### Examples

```ruby
require 'time'
require 'linkyhub_api'

api_instance = LinkyHubApi::DefaultApi.new
opts = {
  webhook_order_paid_request:  # WebhookOrderPaidRequest | 
}

begin
  # Delivered by Atlas as `order.refunded` to apps granted orders:read.
  api_instance.webhook_order_refunded(opts)
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_order_refunded: #{e}"
end
```

#### Using the webhook_order_refunded_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> webhook_order_refunded_with_http_info(opts)

```ruby
begin
  # Delivered by Atlas as `order.refunded` to apps granted orders:read.
  data, status_code, headers = api_instance.webhook_order_refunded_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_order_refunded_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_order_paid_request** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: Not defined


## webhook_product_updated

> webhook_product_updated(opts)

Delivered by Atlas as `product.updated` to apps granted products:read.

### Examples

```ruby
require 'time'
require 'linkyhub_api'

api_instance = LinkyHubApi::DefaultApi.new
opts = {
  webhook_order_paid_request:  # WebhookOrderPaidRequest | 
}

begin
  # Delivered by Atlas as `product.updated` to apps granted products:read.
  api_instance.webhook_product_updated(opts)
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_product_updated: #{e}"
end
```

#### Using the webhook_product_updated_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> webhook_product_updated_with_http_info(opts)

```ruby
begin
  # Delivered by Atlas as `product.updated` to apps granted products:read.
  data, status_code, headers = api_instance.webhook_product_updated_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_product_updated_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_order_paid_request** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: Not defined


## webhook_subscriber_created

> webhook_subscriber_created(opts)

Delivered by Atlas as `subscriber.created` to apps granted audience:read.

### Examples

```ruby
require 'time'
require 'linkyhub_api'

api_instance = LinkyHubApi::DefaultApi.new
opts = {
  webhook_order_paid_request:  # WebhookOrderPaidRequest | 
}

begin
  # Delivered by Atlas as `subscriber.created` to apps granted audience:read.
  api_instance.webhook_subscriber_created(opts)
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_subscriber_created: #{e}"
end
```

#### Using the webhook_subscriber_created_with_http_info variant

This returns an Array which contains the response data (`nil` in this case), status code and headers.

> <Array(nil, Integer, Hash)> webhook_subscriber_created_with_http_info(opts)

```ruby
begin
  # Delivered by Atlas as `subscriber.created` to apps granted audience:read.
  data, status_code, headers = api_instance.webhook_subscriber_created_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => nil
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DefaultApi->webhook_subscriber_created_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **webhook_order_paid_request** | [**WebhookOrderPaidRequest**](WebhookOrderPaidRequest.md) |  | [optional] |

### Return type

nil (empty response body)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: Not defined

