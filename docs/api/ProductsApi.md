# LinkyHubApi::ProductsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**products_create**](ProductsApi.md#products_create) | **POST** /products | Create a product, and the block that sells it, with optional images and variants. Live immediately. An optional Idempotency-Key header makes a retry return the first product (kept 24 hours). |
| [**products_delete**](ProductsApi.md#products_delete) | **DELETE** /products/{productId} | Delete a product that has never sold, and its block. Sold products can only be deactivated. |
| [**products_files_add**](ProductsApi.md#products_files_add) | **POST** /products/{productId}/files | Attach a file buyers receive after paying (multipart, part \&quot;file\&quot;; ≤500 MB). |
| [**products_files_delete**](ProductsApi.md#products_files_delete) | **DELETE** /products/{productId}/files/{assetId} | Remove a delivered file. Buyers who already downloaded it keep their copy. |
| [**products_get**](ProductsApi.md#products_get) | **GET** /products/{productId} | One product in full, with its images and variants. |
| [**products_list**](ProductsApi.md#products_list) | **GET** /products | Products, newest first, with prices, images, variants, stock and sales. Paginated. |
| [**products_make_course**](ProductsApi.md#products_make_course) | **POST** /products/{productId}/course | Turn a product into a course, so buyers get its lessons. |
| [**products_update**](ProductsApi.md#products_update) | **PATCH** /products/{productId} | Change a product. Only the fields sent change; images replace the whole gallery. |


## products_create

> <ProductsList200ResponseDataInner> products_create(products_create_request, opts)

Create a product, and the block that sells it, with optional images and variants. Live immediately. An optional Idempotency-Key header makes a retry return the first product (kept 24 hours).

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

api_instance = LinkyHubApi::ProductsApi.new
products_create_request = LinkyHubApi::ProductsCreateRequest.new({name: 'name_example', price_cents: 37}) # ProductsCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | Repeating it within 24 hours returns the first product; with a different body, a 409.
}

begin
  # Create a product, and the block that sells it, with optional images and variants. Live immediately. An optional Idempotency-Key header makes a retry return the first product (kept 24 hours).
  result = api_instance.products_create(products_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_create: #{e}"
end
```

#### Using the products_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ProductsList200ResponseDataInner>, Integer, Hash)> products_create_with_http_info(products_create_request, opts)

```ruby
begin
  # Create a product, and the block that sells it, with optional images and variants. Live immediately. An optional Idempotency-Key header makes a retry return the first product (kept 24 hours).
  data, status_code, headers = api_instance.products_create_with_http_info(products_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ProductsList200ResponseDataInner>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **products_create_request** | [**ProductsCreateRequest**](ProductsCreateRequest.md) |  |  |
| **idempotency_key** | **String** | Repeating it within 24 hours returns the first product; with a different body, a 409. | [optional] |

### Return type

[**ProductsList200ResponseDataInner**](ProductsList200ResponseDataInner.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## products_delete

> Object products_delete(product_id, opts)

Delete a product that has never sold, and its block. Sold products can only be deactivated.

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

api_instance = LinkyHubApi::ProductsApi.new
product_id = 'product_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Delete a product that has never sold, and its block. Sold products can only be deactivated.
  result = api_instance.products_delete(product_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_delete: #{e}"
end
```

#### Using the products_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> products_delete_with_http_info(product_id, opts)

```ruby
begin
  # Delete a product that has never sold, and its block. Sold products can only be deactivated.
  data, status_code, headers = api_instance.products_delete_with_http_info(product_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **product_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## products_files_add

> Object products_files_add(product_id, file, opts)

Attach a file buyers receive after paying (multipart, part \"file\"; ≤500 MB).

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

api_instance = LinkyHubApi::ProductsApi.new
product_id = 'product_id_example' # String | 
file = 'file_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Attach a file buyers receive after paying (multipart, part \"file\"; ≤500 MB).
  result = api_instance.products_files_add(product_id, file, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_files_add: #{e}"
end
```

#### Using the products_files_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> products_files_add_with_http_info(product_id, file, opts)

```ruby
begin
  # Attach a file buyers receive after paying (multipart, part \"file\"; ≤500 MB).
  data, status_code, headers = api_instance.products_files_add_with_http_info(product_id, file, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_files_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **product_id** | **String** |  |  |
| **file** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json


## products_files_delete

> Object products_files_delete(product_id, asset_id, opts)

Remove a delivered file. Buyers who already downloaded it keep their copy.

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

api_instance = LinkyHubApi::ProductsApi.new
product_id = 'product_id_example' # String | 
asset_id = 'asset_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Remove a delivered file. Buyers who already downloaded it keep their copy.
  result = api_instance.products_files_delete(product_id, asset_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_files_delete: #{e}"
end
```

#### Using the products_files_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> products_files_delete_with_http_info(product_id, asset_id, opts)

```ruby
begin
  # Remove a delivered file. Buyers who already downloaded it keep their copy.
  data, status_code, headers = api_instance.products_files_delete_with_http_info(product_id, asset_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_files_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **product_id** | **String** |  |  |
| **asset_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## products_get

> <ProductsList200ResponseDataInner> products_get(product_id)

One product in full, with its images and variants.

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

api_instance = LinkyHubApi::ProductsApi.new
product_id = 'product_id_example' # String | 

begin
  # One product in full, with its images and variants.
  result = api_instance.products_get(product_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_get: #{e}"
end
```

#### Using the products_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ProductsList200ResponseDataInner>, Integer, Hash)> products_get_with_http_info(product_id)

```ruby
begin
  # One product in full, with its images and variants.
  data, status_code, headers = api_instance.products_get_with_http_info(product_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ProductsList200ResponseDataInner>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **product_id** | **String** |  |  |

### Return type

[**ProductsList200ResponseDataInner**](ProductsList200ResponseDataInner.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## products_list

> <ProductsList200Response> products_list(opts)

Products, newest first, with prices, images, variants, stock and sales. Paginated.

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

api_instance = LinkyHubApi::ProductsApi.new
opts = {
  limit: 56, # Integer | 
  cursor: 'cursor_example', # String | 
  updated_since: Time.parse('2013-10-20T19:20:30+01:00'), # Time | 
  external_id: 'external_id_example' # String | 
}

begin
  # Products, newest first, with prices, images, variants, stock and sales. Paginated.
  result = api_instance.products_list(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_list: #{e}"
end
```

#### Using the products_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ProductsList200Response>, Integer, Hash)> products_list_with_http_info(opts)

```ruby
begin
  # Products, newest first, with prices, images, variants, stock and sales. Paginated.
  data, status_code, headers = api_instance.products_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ProductsList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** |  | [optional] |
| **cursor** | **String** |  | [optional] |
| **updated_since** | **Time** |  | [optional] |
| **external_id** | **String** |  | [optional] |

### Return type

[**ProductsList200Response**](ProductsList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## products_make_course

> Object products_make_course(product_id, opts)

Turn a product into a course, so buyers get its lessons.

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

api_instance = LinkyHubApi::ProductsApi.new
product_id = 'product_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Turn a product into a course, so buyers get its lessons.
  result = api_instance.products_make_course(product_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_make_course: #{e}"
end
```

#### Using the products_make_course_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> products_make_course_with_http_info(product_id, opts)

```ruby
begin
  # Turn a product into a course, so buyers get its lessons.
  data, status_code, headers = api_instance.products_make_course_with_http_info(product_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_make_course_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **product_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## products_update

> <ProductsList200ResponseDataInner> products_update(product_id, products_update_request, opts)

Change a product. Only the fields sent change; images replace the whole gallery.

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

api_instance = LinkyHubApi::ProductsApi.new
product_id = 'product_id_example' # String | 
products_update_request = LinkyHubApi::ProductsUpdateRequest.new # ProductsUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Change a product. Only the fields sent change; images replace the whole gallery.
  result = api_instance.products_update(product_id, products_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_update: #{e}"
end
```

#### Using the products_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ProductsList200ResponseDataInner>, Integer, Hash)> products_update_with_http_info(product_id, products_update_request, opts)

```ruby
begin
  # Change a product. Only the fields sent change; images replace the whole gallery.
  data, status_code, headers = api_instance.products_update_with_http_info(product_id, products_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ProductsList200ResponseDataInner>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProductsApi->products_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **product_id** | **String** |  |  |
| **products_update_request** | [**ProductsUpdateRequest**](ProductsUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

[**ProductsList200ResponseDataInner**](ProductsList200ResponseDataInner.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

