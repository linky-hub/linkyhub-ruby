# LinkyHubApi::LinksApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**links_create**](LinksApi.md#links_create) | **POST** /links | Create a short link to a public URL. The slug is generated unless given. |
| [**links_delete**](LinksApi.md#links_delete) | **DELETE** /links/{linkId} | Delete a short link. Anyone following it afterwards gets a 404. |
| [**links_list**](LinksApi.md#links_list) | **GET** /links | Short links with click counts, and how many the plan allows. |
| [**links_options**](LinksApi.md#links_options) | **PATCH** /links/{linkId}/options | Expiry fallback URL, per-device and per-country destinations, and a password (null clears each). |
| [**links_stats**](LinksApi.md#links_stats) | **GET** /links/{linkId}/stats | A short link over a range: daily clicks and unique clickers, and clicks by country, device, source and campaign. |
| [**links_update**](LinksApi.md#links_update) | **PATCH** /links/{linkId} | Change where a short link points, its title, or switch it off. |


## links_create

> Object links_create(links_create_request, opts)

Create a short link to a public URL. The slug is generated unless given.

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

api_instance = LinkyHubApi::LinksApi.new
links_create_request = LinkyHubApi::LinksCreateRequest.new({destination: 'destination_example'}) # LinksCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Create a short link to a public URL. The slug is generated unless given.
  result = api_instance.links_create(links_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LinksApi->links_create: #{e}"
end
```

#### Using the links_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> links_create_with_http_info(links_create_request, opts)

```ruby
begin
  # Create a short link to a public URL. The slug is generated unless given.
  data, status_code, headers = api_instance.links_create_with_http_info(links_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LinksApi->links_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **links_create_request** | [**LinksCreateRequest**](LinksCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## links_delete

> Object links_delete(link_id, opts)

Delete a short link. Anyone following it afterwards gets a 404.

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

api_instance = LinkyHubApi::LinksApi.new
link_id = 'link_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Delete a short link. Anyone following it afterwards gets a 404.
  result = api_instance.links_delete(link_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LinksApi->links_delete: #{e}"
end
```

#### Using the links_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> links_delete_with_http_info(link_id, opts)

```ruby
begin
  # Delete a short link. Anyone following it afterwards gets a 404.
  data, status_code, headers = api_instance.links_delete_with_http_info(link_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LinksApi->links_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **link_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## links_list

> <PagesList200Response> links_list

Short links with click counts, and how many the plan allows.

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

api_instance = LinkyHubApi::LinksApi.new

begin
  # Short links with click counts, and how many the plan allows.
  result = api_instance.links_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LinksApi->links_list: #{e}"
end
```

#### Using the links_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> links_list_with_http_info

```ruby
begin
  # Short links with click counts, and how many the plan allows.
  data, status_code, headers = api_instance.links_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LinksApi->links_list_with_http_info: #{e}"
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


## links_options

> Object links_options(link_id, links_options_request, opts)

Expiry fallback URL, per-device and per-country destinations, and a password (null clears each).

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

api_instance = LinkyHubApi::LinksApi.new
link_id = 'link_id_example' # String | 
links_options_request = LinkyHubApi::LinksOptionsRequest.new # LinksOptionsRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Expiry fallback URL, per-device and per-country destinations, and a password (null clears each).
  result = api_instance.links_options(link_id, links_options_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LinksApi->links_options: #{e}"
end
```

#### Using the links_options_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> links_options_with_http_info(link_id, links_options_request, opts)

```ruby
begin
  # Expiry fallback URL, per-device and per-country destinations, and a password (null clears each).
  data, status_code, headers = api_instance.links_options_with_http_info(link_id, links_options_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LinksApi->links_options_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **link_id** | **String** |  |  |
| **links_options_request** | [**LinksOptionsRequest**](LinksOptionsRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## links_stats

> Object links_stats(link_id, opts)

A short link over a range: daily clicks and unique clickers, and clicks by country, device, source and campaign.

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

api_instance = LinkyHubApi::LinksApi.new
link_id = 'link_id_example' # String | 
opts = {
  range: '7d' # String | 
}

begin
  # A short link over a range: daily clicks and unique clickers, and clicks by country, device, source and campaign.
  result = api_instance.links_stats(link_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LinksApi->links_stats: #{e}"
end
```

#### Using the links_stats_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> links_stats_with_http_info(link_id, opts)

```ruby
begin
  # A short link over a range: daily clicks and unique clickers, and clicks by country, device, source and campaign.
  data, status_code, headers = api_instance.links_stats_with_http_info(link_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LinksApi->links_stats_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **link_id** | **String** |  |  |
| **range** | **String** |  | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## links_update

> Object links_update(link_id, links_update_request, opts)

Change where a short link points, its title, or switch it off.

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

api_instance = LinkyHubApi::LinksApi.new
link_id = 'link_id_example' # String | 
links_update_request = LinkyHubApi::LinksUpdateRequest.new # LinksUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Change where a short link points, its title, or switch it off.
  result = api_instance.links_update(link_id, links_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LinksApi->links_update: #{e}"
end
```

#### Using the links_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> links_update_with_http_info(link_id, links_update_request, opts)

```ruby
begin
  # Change where a short link points, its title, or switch it off.
  data, status_code, headers = api_instance.links_update_with_http_info(link_id, links_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LinksApi->links_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **link_id** | **String** |  |  |
| **links_update_request** | [**LinksUpdateRequest**](LinksUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

