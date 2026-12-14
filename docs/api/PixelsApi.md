# LinkyHubApi::PixelsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**pixels_delete**](PixelsApi.md#pixels_delete) | **DELETE** /pixels/{provider} | Remove a provider’s pixel from the page. |
| [**pixels_list**](PixelsApi.md#pixels_list) | **GET** /pixels | Tracking pixels on the main page, and the providers that can be added. |
| [**pixels_set**](PixelsApi.md#pixels_set) | **PUT** /pixels/{provider} | Add or change a provider’s pixel id (paid plans). An empty id removes it. |


## pixels_delete

> Object pixels_delete(provider, opts)

Remove a provider’s pixel from the page.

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

api_instance = LinkyHubApi::PixelsApi.new
provider = 'COOKIEMUNCH' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Remove a provider’s pixel from the page.
  result = api_instance.pixels_delete(provider, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PixelsApi->pixels_delete: #{e}"
end
```

#### Using the pixels_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pixels_delete_with_http_info(provider, opts)

```ruby
begin
  # Remove a provider’s pixel from the page.
  data, status_code, headers = api_instance.pixels_delete_with_http_info(provider, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PixelsApi->pixels_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **provider** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## pixels_list

> <PagesList200Response> pixels_list

Tracking pixels on the main page, and the providers that can be added.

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

api_instance = LinkyHubApi::PixelsApi.new

begin
  # Tracking pixels on the main page, and the providers that can be added.
  result = api_instance.pixels_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PixelsApi->pixels_list: #{e}"
end
```

#### Using the pixels_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> pixels_list_with_http_info

```ruby
begin
  # Tracking pixels on the main page, and the providers that can be added.
  data, status_code, headers = api_instance.pixels_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PixelsApi->pixels_list_with_http_info: #{e}"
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


## pixels_set

> Object pixels_set(provider, pixels_set_request, opts)

Add or change a provider’s pixel id (paid plans). An empty id removes it.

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

api_instance = LinkyHubApi::PixelsApi.new
provider = 'COOKIEMUNCH' # String | 
pixels_set_request = LinkyHubApi::PixelsSetRequest.new({pixel_id: 'pixel_id_example'}) # PixelsSetRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Add or change a provider’s pixel id (paid plans). An empty id removes it.
  result = api_instance.pixels_set(provider, pixels_set_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PixelsApi->pixels_set: #{e}"
end
```

#### Using the pixels_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pixels_set_with_http_info(provider, pixels_set_request, opts)

```ruby
begin
  # Add or change a provider’s pixel id (paid plans). An empty id removes it.
  data, status_code, headers = api_instance.pixels_set_with_http_info(provider, pixels_set_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PixelsApi->pixels_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **provider** | **String** |  |  |
| **pixels_set_request** | [**PixelsSetRequest**](PixelsSetRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

