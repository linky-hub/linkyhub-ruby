# LinkyHubApi::DiscountsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**discounts_create**](DiscountsApi.md#discounts_create) | **POST** /discounts | Create a code buyers enter at checkout. Live immediately; it costs the creator real money. |
| [**discounts_delete**](DiscountsApi.md#discounts_delete) | **DELETE** /discounts/{discountId} | Delete a code. Orders that used it keep their price. |
| [**discounts_list**](DiscountsApi.md#discounts_list) | **GET** /discounts | Discount codes, what they take off, and how often they were used. |
| [**discounts_update**](DiscountsApi.md#discounts_update) | **PATCH** /discounts/{discountId} | Switch a code on or off. |


## discounts_create

> Object discounts_create(discounts_create_request, opts)

Create a code buyers enter at checkout. Live immediately; it costs the creator real money.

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

api_instance = LinkyHubApi::DiscountsApi.new
discounts_create_request = LinkyHubApi::DiscountsCreateRequest.new({code: 'code_example', kind: 'PERCENT', value: 37}) # DiscountsCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Create a code buyers enter at checkout. Live immediately; it costs the creator real money.
  result = api_instance.discounts_create(discounts_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DiscountsApi->discounts_create: #{e}"
end
```

#### Using the discounts_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> discounts_create_with_http_info(discounts_create_request, opts)

```ruby
begin
  # Create a code buyers enter at checkout. Live immediately; it costs the creator real money.
  data, status_code, headers = api_instance.discounts_create_with_http_info(discounts_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DiscountsApi->discounts_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **discounts_create_request** | [**DiscountsCreateRequest**](DiscountsCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## discounts_delete

> Object discounts_delete(discount_id, opts)

Delete a code. Orders that used it keep their price.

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

api_instance = LinkyHubApi::DiscountsApi.new
discount_id = 'discount_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Delete a code. Orders that used it keep their price.
  result = api_instance.discounts_delete(discount_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DiscountsApi->discounts_delete: #{e}"
end
```

#### Using the discounts_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> discounts_delete_with_http_info(discount_id, opts)

```ruby
begin
  # Delete a code. Orders that used it keep their price.
  data, status_code, headers = api_instance.discounts_delete_with_http_info(discount_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DiscountsApi->discounts_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **discount_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## discounts_list

> <PagesList200Response> discounts_list

Discount codes, what they take off, and how often they were used.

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

api_instance = LinkyHubApi::DiscountsApi.new

begin
  # Discount codes, what they take off, and how often they were used.
  result = api_instance.discounts_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DiscountsApi->discounts_list: #{e}"
end
```

#### Using the discounts_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> discounts_list_with_http_info

```ruby
begin
  # Discount codes, what they take off, and how often they were used.
  data, status_code, headers = api_instance.discounts_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DiscountsApi->discounts_list_with_http_info: #{e}"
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


## discounts_update

> Object discounts_update(discount_id, discounts_update_request, opts)

Switch a code on or off.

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

api_instance = LinkyHubApi::DiscountsApi.new
discount_id = 'discount_id_example' # String | 
discounts_update_request = LinkyHubApi::DiscountsUpdateRequest.new({is_active: false}) # DiscountsUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Switch a code on or off.
  result = api_instance.discounts_update(discount_id, discounts_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DiscountsApi->discounts_update: #{e}"
end
```

#### Using the discounts_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> discounts_update_with_http_info(discount_id, discounts_update_request, opts)

```ruby
begin
  # Switch a code on or off.
  data, status_code, headers = api_instance.discounts_update_with_http_info(discount_id, discounts_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DiscountsApi->discounts_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **discount_id** | **String** |  |  |
| **discounts_update_request** | [**DiscountsUpdateRequest**](DiscountsUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

