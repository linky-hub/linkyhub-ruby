# LinkyHubApi::MediaApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**media_upload**](MediaApi.md#media_upload) | **POST** /media | Upload an image (multipart, part \&quot;file\&quot;) and get a URL for product images or block settings. |


## media_upload

> Object media_upload(file)

Upload an image (multipart, part \"file\") and get a URL for product images or block settings.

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

begin
  # Upload an image (multipart, part \"file\") and get a URL for product images or block settings.
  result = api_instance.media_upload(file)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MediaApi->media_upload: #{e}"
end
```

#### Using the media_upload_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> media_upload_with_http_info(file)

```ruby
begin
  # Upload an image (multipart, part \"file\") and get a URL for product images or block settings.
  data, status_code, headers = api_instance.media_upload_with_http_info(file)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json

