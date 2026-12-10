# LinkyHubApi::ShopifyApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**shopify_disconnect**](ShopifyApi.md#shopify_disconnect) | **DELETE** /shopify | Disconnect Shopify and delete the products it created. |
| [**shopify_get**](ShopifyApi.md#shopify_get) | **GET** /shopify | The connected Shopify store, if any, and how its last sync went. Never the token. |
| [**shopify_sync**](ShopifyApi.md#shopify_sync) | **POST** /shopify/sync | Pull the Shopify store’s products in, updating ones already synced. |


## shopify_disconnect

> Object shopify_disconnect

Disconnect Shopify and delete the products it created.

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

api_instance = LinkyHubApi::ShopifyApi.new

begin
  # Disconnect Shopify and delete the products it created.
  result = api_instance.shopify_disconnect
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ShopifyApi->shopify_disconnect: #{e}"
end
```

#### Using the shopify_disconnect_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> shopify_disconnect_with_http_info

```ruby
begin
  # Disconnect Shopify and delete the products it created.
  data, status_code, headers = api_instance.shopify_disconnect_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ShopifyApi->shopify_disconnect_with_http_info: #{e}"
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


## shopify_get

> Object shopify_get

The connected Shopify store, if any, and how its last sync went. Never the token.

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

api_instance = LinkyHubApi::ShopifyApi.new

begin
  # The connected Shopify store, if any, and how its last sync went. Never the token.
  result = api_instance.shopify_get
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ShopifyApi->shopify_get: #{e}"
end
```

#### Using the shopify_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> shopify_get_with_http_info

```ruby
begin
  # The connected Shopify store, if any, and how its last sync went. Never the token.
  data, status_code, headers = api_instance.shopify_get_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ShopifyApi->shopify_get_with_http_info: #{e}"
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


## shopify_sync

> Object shopify_sync

Pull the Shopify store’s products in, updating ones already synced.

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

api_instance = LinkyHubApi::ShopifyApi.new

begin
  # Pull the Shopify store’s products in, updating ones already synced.
  result = api_instance.shopify_sync
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ShopifyApi->shopify_sync: #{e}"
end
```

#### Using the shopify_sync_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> shopify_sync_with_http_info

```ruby
begin
  # Pull the Shopify store’s products in, updating ones already synced.
  data, status_code, headers = api_instance.shopify_sync_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ShopifyApi->shopify_sync_with_http_info: #{e}"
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

