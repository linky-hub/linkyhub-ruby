# LinkyHubApi::PrintOnDemandApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**print_on_demand_connect**](PrintOnDemandApi.md#print_on_demand_connect) | **PUT** /print-on-demand | Connect Printful or Printify with the provider’s API key, then call printOnDemand.sync. |
| [**print_on_demand_disconnect**](PrintOnDemandApi.md#print_on_demand_disconnect) | **DELETE** /print-on-demand | Disconnect the print provider and delete the products it created. |
| [**print_on_demand_get**](PrintOnDemandApi.md#print_on_demand_get) | **GET** /print-on-demand | The connected print provider, if any, and how its last sync went. Never the API key. |
| [**print_on_demand_sync**](PrintOnDemandApi.md#print_on_demand_sync) | **POST** /print-on-demand/sync | Pull the print provider’s catalogue into products, updating ones already synced. |


## print_on_demand_connect

> Object print_on_demand_connect(print_on_demand_connect_request, opts)

Connect Printful or Printify with the provider’s API key, then call printOnDemand.sync.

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

api_instance = LinkyHubApi::PrintOnDemandApi.new
print_on_demand_connect_request = LinkyHubApi::PrintOnDemandConnectRequest.new({provider: 'PRINTFUL', api_key: 'api_key_example'}) # PrintOnDemandConnectRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Connect Printful or Printify with the provider’s API key, then call printOnDemand.sync.
  result = api_instance.print_on_demand_connect(print_on_demand_connect_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PrintOnDemandApi->print_on_demand_connect: #{e}"
end
```

#### Using the print_on_demand_connect_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> print_on_demand_connect_with_http_info(print_on_demand_connect_request, opts)

```ruby
begin
  # Connect Printful or Printify with the provider’s API key, then call printOnDemand.sync.
  data, status_code, headers = api_instance.print_on_demand_connect_with_http_info(print_on_demand_connect_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PrintOnDemandApi->print_on_demand_connect_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **print_on_demand_connect_request** | [**PrintOnDemandConnectRequest**](PrintOnDemandConnectRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## print_on_demand_disconnect

> Object print_on_demand_disconnect(opts)

Disconnect the print provider and delete the products it created.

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

api_instance = LinkyHubApi::PrintOnDemandApi.new
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Disconnect the print provider and delete the products it created.
  result = api_instance.print_on_demand_disconnect(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PrintOnDemandApi->print_on_demand_disconnect: #{e}"
end
```

#### Using the print_on_demand_disconnect_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> print_on_demand_disconnect_with_http_info(opts)

```ruby
begin
  # Disconnect the print provider and delete the products it created.
  data, status_code, headers = api_instance.print_on_demand_disconnect_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PrintOnDemandApi->print_on_demand_disconnect_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## print_on_demand_get

> Object print_on_demand_get

The connected print provider, if any, and how its last sync went. Never the API key.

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

api_instance = LinkyHubApi::PrintOnDemandApi.new

begin
  # The connected print provider, if any, and how its last sync went. Never the API key.
  result = api_instance.print_on_demand_get
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PrintOnDemandApi->print_on_demand_get: #{e}"
end
```

#### Using the print_on_demand_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> print_on_demand_get_with_http_info

```ruby
begin
  # The connected print provider, if any, and how its last sync went. Never the API key.
  data, status_code, headers = api_instance.print_on_demand_get_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PrintOnDemandApi->print_on_demand_get_with_http_info: #{e}"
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


## print_on_demand_sync

> Object print_on_demand_sync(opts)

Pull the print provider’s catalogue into products, updating ones already synced.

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

api_instance = LinkyHubApi::PrintOnDemandApi.new
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Pull the print provider’s catalogue into products, updating ones already synced.
  result = api_instance.print_on_demand_sync(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PrintOnDemandApi->print_on_demand_sync: #{e}"
end
```

#### Using the print_on_demand_sync_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> print_on_demand_sync_with_http_info(opts)

```ruby
begin
  # Pull the print provider’s catalogue into products, updating ones already synced.
  data, status_code, headers = api_instance.print_on_demand_sync_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PrintOnDemandApi->print_on_demand_sync_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

