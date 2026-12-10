# LinkyHubApi::BumpsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**bumps_create**](BumpsApi.md#bumps_create) | **POST** /bumps | Offer one of the creator’s products as a checkout add-on. |
| [**bumps_delete**](BumpsApi.md#bumps_delete) | **DELETE** /bumps/{bumpId} | Delete an order bump. |
| [**bumps_list**](BumpsApi.md#bumps_list) | **GET** /bumps | Order bumps: discounted add-ons offered at checkout. |
| [**bumps_update**](BumpsApi.md#bumps_update) | **PATCH** /bumps/{bumpId} | Switch an order bump on or off. |


## bumps_create

> Object bumps_create(bumps_create_request)

Offer one of the creator’s products as a checkout add-on.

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

api_instance = LinkyHubApi::BumpsApi.new
bumps_create_request = LinkyHubApi::BumpsCreateRequest.new({product_id: 'product_id_example', headline: 'headline_example', discount_percent: 37}) # BumpsCreateRequest | 

begin
  # Offer one of the creator’s products as a checkout add-on.
  result = api_instance.bumps_create(bumps_create_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BumpsApi->bumps_create: #{e}"
end
```

#### Using the bumps_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> bumps_create_with_http_info(bumps_create_request)

```ruby
begin
  # Offer one of the creator’s products as a checkout add-on.
  data, status_code, headers = api_instance.bumps_create_with_http_info(bumps_create_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BumpsApi->bumps_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **bumps_create_request** | [**BumpsCreateRequest**](BumpsCreateRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## bumps_delete

> Object bumps_delete(bump_id)

Delete an order bump.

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

api_instance = LinkyHubApi::BumpsApi.new
bump_id = 'bump_id_example' # String | 

begin
  # Delete an order bump.
  result = api_instance.bumps_delete(bump_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BumpsApi->bumps_delete: #{e}"
end
```

#### Using the bumps_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> bumps_delete_with_http_info(bump_id)

```ruby
begin
  # Delete an order bump.
  data, status_code, headers = api_instance.bumps_delete_with_http_info(bump_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BumpsApi->bumps_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **bump_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## bumps_list

> <PagesList200Response> bumps_list

Order bumps: discounted add-ons offered at checkout.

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

api_instance = LinkyHubApi::BumpsApi.new

begin
  # Order bumps: discounted add-ons offered at checkout.
  result = api_instance.bumps_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BumpsApi->bumps_list: #{e}"
end
```

#### Using the bumps_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> bumps_list_with_http_info

```ruby
begin
  # Order bumps: discounted add-ons offered at checkout.
  data, status_code, headers = api_instance.bumps_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BumpsApi->bumps_list_with_http_info: #{e}"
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


## bumps_update

> Object bumps_update(bump_id, discounts_update_request)

Switch an order bump on or off.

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

api_instance = LinkyHubApi::BumpsApi.new
bump_id = 'bump_id_example' # String | 
discounts_update_request = LinkyHubApi::DiscountsUpdateRequest.new({is_active: false}) # DiscountsUpdateRequest | 

begin
  # Switch an order bump on or off.
  result = api_instance.bumps_update(bump_id, discounts_update_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BumpsApi->bumps_update: #{e}"
end
```

#### Using the bumps_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> bumps_update_with_http_info(bump_id, discounts_update_request)

```ruby
begin
  # Switch an order bump on or off.
  data, status_code, headers = api_instance.bumps_update_with_http_info(bump_id, discounts_update_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BumpsApi->bumps_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **bump_id** | **String** |  |  |
| **discounts_update_request** | [**DiscountsUpdateRequest**](DiscountsUpdateRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

