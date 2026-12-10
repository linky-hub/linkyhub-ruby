# LinkyHubApi::ImportApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**import_apply**](ImportApi.md#import_apply) | **POST** /import | Add reviewed links to the page as link blocks; replaceExisting first deletes every link block. |
| [**import_preview**](ImportApi.md#import_preview) | **POST** /import/preview | Read the links off a public Linktree, Beacons or bio.link page. Writes nothing. |


## import_apply

> Object import_apply(import_apply_request)

Add reviewed links to the page as link blocks; replaceExisting first deletes every link block.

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

api_instance = LinkyHubApi::ImportApi.new
import_apply_request = LinkyHubApi::ImportApplyRequest.new({links: [LinkyHubApi::ImportApplyRequestLinksInner.new({title: 'title_example', url: 'url_example'})], replace_existing: false}) # ImportApplyRequest | 

begin
  # Add reviewed links to the page as link blocks; replaceExisting first deletes every link block.
  result = api_instance.import_apply(import_apply_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ImportApi->import_apply: #{e}"
end
```

#### Using the import_apply_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> import_apply_with_http_info(import_apply_request)

```ruby
begin
  # Add reviewed links to the page as link blocks; replaceExisting first deletes every link block.
  data, status_code, headers = api_instance.import_apply_with_http_info(import_apply_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ImportApi->import_apply_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **import_apply_request** | [**ImportApplyRequest**](ImportApplyRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## import_preview

> Object import_preview(import_preview_request)

Read the links off a public Linktree, Beacons or bio.link page. Writes nothing.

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

api_instance = LinkyHubApi::ImportApi.new
import_preview_request = LinkyHubApi::ImportPreviewRequest.new({url: 'url_example'}) # ImportPreviewRequest | 

begin
  # Read the links off a public Linktree, Beacons or bio.link page. Writes nothing.
  result = api_instance.import_preview(import_preview_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ImportApi->import_preview: #{e}"
end
```

#### Using the import_preview_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> import_preview_with_http_info(import_preview_request)

```ruby
begin
  # Read the links off a public Linktree, Beacons or bio.link page. Writes nothing.
  data, status_code, headers = api_instance.import_preview_with_http_info(import_preview_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ImportApi->import_preview_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **import_preview_request** | [**ImportPreviewRequest**](ImportPreviewRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

