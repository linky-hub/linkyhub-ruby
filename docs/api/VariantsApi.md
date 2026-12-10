# LinkyHubApi::VariantsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**variants_create**](VariantsApi.md#variants_create) | **POST** /products/{productId}/variants | Add a size, colour or other option. Buyers must then pick one at checkout. |
| [**variants_delete**](VariantsApi.md#variants_delete) | **DELETE** /variants/{variantId} | Delete a variant. Past orders keep their amounts. |
| [**variants_inventory**](VariantsApi.md#variants_inventory) | **PUT** /variants/{variantId}/inventory | Set one variant’s stock; null means untracked. |
| [**variants_update**](VariantsApi.md#variants_update) | **PATCH** /variants/{variantId} | Change a variant’s name, SKU, price, stock, order or availability. |


## variants_create

> Object variants_create(product_id, products_create_request_variants_inner)

Add a size, colour or other option. Buyers must then pick one at checkout.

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

api_instance = LinkyHubApi::VariantsApi.new
product_id = 'product_id_example' # String | 
products_create_request_variants_inner = LinkyHubApi::ProductsCreateRequestVariantsInner.new({name: 'name_example'}) # ProductsCreateRequestVariantsInner | 

begin
  # Add a size, colour or other option. Buyers must then pick one at checkout.
  result = api_instance.variants_create(product_id, products_create_request_variants_inner)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling VariantsApi->variants_create: #{e}"
end
```

#### Using the variants_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> variants_create_with_http_info(product_id, products_create_request_variants_inner)

```ruby
begin
  # Add a size, colour or other option. Buyers must then pick one at checkout.
  data, status_code, headers = api_instance.variants_create_with_http_info(product_id, products_create_request_variants_inner)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling VariantsApi->variants_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **product_id** | **String** |  |  |
| **products_create_request_variants_inner** | [**ProductsCreateRequestVariantsInner**](ProductsCreateRequestVariantsInner.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## variants_delete

> Object variants_delete(variant_id)

Delete a variant. Past orders keep their amounts.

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

api_instance = LinkyHubApi::VariantsApi.new
variant_id = 'variant_id_example' # String | 

begin
  # Delete a variant. Past orders keep their amounts.
  result = api_instance.variants_delete(variant_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling VariantsApi->variants_delete: #{e}"
end
```

#### Using the variants_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> variants_delete_with_http_info(variant_id)

```ruby
begin
  # Delete a variant. Past orders keep their amounts.
  data, status_code, headers = api_instance.variants_delete_with_http_info(variant_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling VariantsApi->variants_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **variant_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## variants_inventory

> Object variants_inventory(variant_id, inventory_set_request)

Set one variant’s stock; null means untracked.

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

api_instance = LinkyHubApi::VariantsApi.new
variant_id = 'variant_id_example' # String | 
inventory_set_request = LinkyHubApi::InventorySetRequest.new({inventory: 37}) # InventorySetRequest | 

begin
  # Set one variant’s stock; null means untracked.
  result = api_instance.variants_inventory(variant_id, inventory_set_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling VariantsApi->variants_inventory: #{e}"
end
```

#### Using the variants_inventory_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> variants_inventory_with_http_info(variant_id, inventory_set_request)

```ruby
begin
  # Set one variant’s stock; null means untracked.
  data, status_code, headers = api_instance.variants_inventory_with_http_info(variant_id, inventory_set_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling VariantsApi->variants_inventory_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **variant_id** | **String** |  |  |
| **inventory_set_request** | [**InventorySetRequest**](InventorySetRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## variants_update

> Object variants_update(variant_id, variants_update_request)

Change a variant’s name, SKU, price, stock, order or availability.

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

api_instance = LinkyHubApi::VariantsApi.new
variant_id = 'variant_id_example' # String | 
variants_update_request = LinkyHubApi::VariantsUpdateRequest.new # VariantsUpdateRequest | 

begin
  # Change a variant’s name, SKU, price, stock, order or availability.
  result = api_instance.variants_update(variant_id, variants_update_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling VariantsApi->variants_update: #{e}"
end
```

#### Using the variants_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> variants_update_with_http_info(variant_id, variants_update_request)

```ruby
begin
  # Change a variant’s name, SKU, price, stock, order or availability.
  data, status_code, headers = api_instance.variants_update_with_http_info(variant_id, variants_update_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling VariantsApi->variants_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **variant_id** | **String** |  |  |
| **variants_update_request** | [**VariantsUpdateRequest**](VariantsUpdateRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

