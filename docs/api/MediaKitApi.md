# LinkyHubApi::MediaKitApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**media_kit_get**](MediaKitApi.md#media_kit_get) | **GET** /media-kit | The media kit: its copy, which numbers it shows, whether it is published, and its private link. |
| [**media_kit_rotate_link**](MediaKitApi.md#media_kit_rotate_link) | **POST** /media-kit/rotate-link | Give the media kit a new private link. Links already sent stop working. |
| [**media_kit_update**](MediaKitApi.md#media_kit_update) | **PUT** /media-kit | Replace the media kit’s copy and switches. Publishing it needs a paid plan. |


## media_kit_get

> Object media_kit_get

The media kit: its copy, which numbers it shows, whether it is published, and its private link.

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

api_instance = LinkyHubApi::MediaKitApi.new

begin
  # The media kit: its copy, which numbers it shows, whether it is published, and its private link.
  result = api_instance.media_kit_get
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaKitApi->media_kit_get: #{e}"
end
```

#### Using the media_kit_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> media_kit_get_with_http_info

```ruby
begin
  # The media kit: its copy, which numbers it shows, whether it is published, and its private link.
  data, status_code, headers = api_instance.media_kit_get_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaKitApi->media_kit_get_with_http_info: #{e}"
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


## media_kit_rotate_link

> Object media_kit_rotate_link(opts)

Give the media kit a new private link. Links already sent stop working.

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

api_instance = LinkyHubApi::MediaKitApi.new
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Give the media kit a new private link. Links already sent stop working.
  result = api_instance.media_kit_rotate_link(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaKitApi->media_kit_rotate_link: #{e}"
end
```

#### Using the media_kit_rotate_link_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> media_kit_rotate_link_with_http_info(opts)

```ruby
begin
  # Give the media kit a new private link. Links already sent stop working.
  data, status_code, headers = api_instance.media_kit_rotate_link_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaKitApi->media_kit_rotate_link_with_http_info: #{e}"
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


## media_kit_update

> Object media_kit_update(media_kit_update_request, opts)

Replace the media kit’s copy and switches. Publishing it needs a paid plan.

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

api_instance = LinkyHubApi::MediaKitApi.new
media_kit_update_request = LinkyHubApi::MediaKitUpdateRequest.new({show_views: false, show_clicks: false, show_countries: false, show_devices: false, show_top_links: false, show_subscriber_count: false, is_published: false}) # MediaKitUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Replace the media kit’s copy and switches. Publishing it needs a paid plan.
  result = api_instance.media_kit_update(media_kit_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaKitApi->media_kit_update: #{e}"
end
```

#### Using the media_kit_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> media_kit_update_with_http_info(media_kit_update_request, opts)

```ruby
begin
  # Replace the media kit’s copy and switches. Publishing it needs a paid plan.
  data, status_code, headers = api_instance.media_kit_update_with_http_info(media_kit_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaKitApi->media_kit_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **media_kit_update_request** | [**MediaKitUpdateRequest**](MediaKitUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

