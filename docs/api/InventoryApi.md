# LinkyHubApi::InventoryApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**inventory_set**](InventoryApi.md#inventory_set) | **PUT** /products/{productId}/inventory | Set a product’s stock. 0 marks it sold out; null means unlimited. |


## inventory_set

> Object inventory_set(product_id, inventory_set_request, opts)

Set a product’s stock. 0 marks it sold out; null means unlimited.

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

api_instance = LinkyHubApi::InventoryApi.new
product_id = 'product_id_example' # String | 
inventory_set_request = LinkyHubApi::InventorySetRequest.new({inventory: 37}) # InventorySetRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Set a product’s stock. 0 marks it sold out; null means unlimited.
  result = api_instance.inventory_set(product_id, inventory_set_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InventoryApi->inventory_set: #{e}"
end
```

#### Using the inventory_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> inventory_set_with_http_info(product_id, inventory_set_request, opts)

```ruby
begin
  # Set a product’s stock. 0 marks it sold out; null means unlimited.
  data, status_code, headers = api_instance.inventory_set_with_http_info(product_id, inventory_set_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InventoryApi->inventory_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **product_id** | **String** |  |  |
| **inventory_set_request** | [**InventorySetRequest**](InventorySetRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

