# LinkyHubApi::MediaApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**media_fonts**](MediaApi.md#media_fonts) | **POST** /media/fonts | Upload a custom font (Pro; multipart part \&quot;file\&quot;; WOFF2, WOFF, TTF or OTF, ≤2 MB; 10 font uploads an hour; rebuilt and stored as WOFF2). Use the url in theme.typography.customFonts. |
| [**media_upload**](MediaApi.md#media_upload) | **POST** /media | Upload an image or SVG icon (multipart, part \&quot;file\&quot;; images ≤8 MB, SVG ≤100 KB, sanitised) and get a URL for product images or block settings. |
| [**media_videos**](MediaApi.md#media_videos) | **POST** /media/videos | Upload a video (Pro) for a video background or block: multipart part \&quot;file\&quot;, or the raw bytes with Content-Type: video/mp4|video/webm|video/quicktime and options in the query (≤200 MB either way, streamed to disk; 10 video uploads an hour). MP4, MOV or WebM in; out comes a web-ready H.264 MP4 (faststart, longest side &#x60;width&#x60;, default 720) and a WebP poster. Optional start, duration (≤120 s), mute. |


## media_fonts

> Object media_fonts(file, opts)

Upload a custom font (Pro; multipart part \"file\"; WOFF2, WOFF, TTF or OTF, ≤2 MB; 10 font uploads an hour; rebuilt and stored as WOFF2). Use the url in theme.typography.customFonts.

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

api_instance = LinkyHubApi::MediaApi.new
file = 'file_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example', # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
  family: 'family_example' # String | Echoed back, for customFonts.
}

begin
  # Upload a custom font (Pro; multipart part \"file\"; WOFF2, WOFF, TTF or OTF, ≤2 MB; 10 font uploads an hour; rebuilt and stored as WOFF2). Use the url in theme.typography.customFonts.
  result = api_instance.media_fonts(file, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaApi->media_fonts: #{e}"
end
```

#### Using the media_fonts_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> media_fonts_with_http_info(file, opts)

```ruby
begin
  # Upload a custom font (Pro; multipart part \"file\"; WOFF2, WOFF, TTF or OTF, ≤2 MB; 10 font uploads an hour; rebuilt and stored as WOFF2). Use the url in theme.typography.customFonts.
  data, status_code, headers = api_instance.media_fonts_with_http_info(file, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaApi->media_fonts_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **file** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |
| **family** | **String** | Echoed back, for customFonts. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json


## media_upload

> Object media_upload(file, opts)

Upload an image or SVG icon (multipart, part \"file\"; images ≤8 MB, SVG ≤100 KB, sanitised) and get a URL for product images or block settings.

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

api_instance = LinkyHubApi::MediaApi.new
file = 'file_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Upload an image or SVG icon (multipart, part \"file\"; images ≤8 MB, SVG ≤100 KB, sanitised) and get a URL for product images or block settings.
  result = api_instance.media_upload(file, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaApi->media_upload: #{e}"
end
```

#### Using the media_upload_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> media_upload_with_http_info(file, opts)

```ruby
begin
  # Upload an image or SVG icon (multipart, part \"file\"; images ≤8 MB, SVG ≤100 KB, sanitised) and get a URL for product images or block settings.
  data, status_code, headers = api_instance.media_upload_with_http_info(file, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaApi->media_upload_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **file** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json


## media_videos

> Object media_videos(file, opts)

Upload a video (Pro) for a video background or block: multipart part \"file\", or the raw bytes with Content-Type: video/mp4|video/webm|video/quicktime and options in the query (≤200 MB either way, streamed to disk; 10 video uploads an hour). MP4, MOV or WebM in; out comes a web-ready H.264 MP4 (faststart, longest side `width`, default 720) and a WebP poster. Optional start, duration (≤120 s), mute.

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

api_instance = LinkyHubApi::MediaApi.new
file = 'file_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example', # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
  width: 56, # Integer | Longest side of the output in px (default 720).
  start: 8.14, # Float | Seconds to skip from the start.
  duration: 8.14, # Float | Seconds to keep (max 120).
  mute: true # Boolean | Drop the audio track.
}

begin
  # Upload a video (Pro) for a video background or block: multipart part \"file\", or the raw bytes with Content-Type: video/mp4|video/webm|video/quicktime and options in the query (≤200 MB either way, streamed to disk; 10 video uploads an hour). MP4, MOV or WebM in; out comes a web-ready H.264 MP4 (faststart, longest side `width`, default 720) and a WebP poster. Optional start, duration (≤120 s), mute.
  result = api_instance.media_videos(file, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaApi->media_videos: #{e}"
end
```

#### Using the media_videos_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> media_videos_with_http_info(file, opts)

```ruby
begin
  # Upload a video (Pro) for a video background or block: multipart part \"file\", or the raw bytes with Content-Type: video/mp4|video/webm|video/quicktime and options in the query (≤200 MB either way, streamed to disk; 10 video uploads an hour). MP4, MOV or WebM in; out comes a web-ready H.264 MP4 (faststart, longest side `width`, default 720) and a WebP poster. Optional start, duration (≤120 s), mute.
  data, status_code, headers = api_instance.media_videos_with_http_info(file, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaApi->media_videos_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **file** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |
| **width** | **Integer** | Longest side of the output in px (default 720). | [optional] |
| **start** | **Float** | Seconds to skip from the start. | [optional] |
| **duration** | **Float** | Seconds to keep (max 120). | [optional] |
| **mute** | **Boolean** | Drop the audio track. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json

