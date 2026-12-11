# LinkyHubApi::ImportApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**import_apply**](ImportApi.md#import_apply) | **POST** /import | Add reviewed links to the page as link blocks; replaceExisting first deletes every link block. |
| [**import_preview**](ImportApi.md#import_preview) | **POST** /import/preview | Read the links off a public Linktree, Beacons or bio.link page. Writes nothing. |


## import_apply

> Object import_apply(import_apply_request, opts)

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
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Add reviewed links to the page as link blocks; replaceExisting first deletes every link block.
  result = api_instance.import_apply(import_apply_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ImportApi->import_apply: #{e}"
end
```

#### Using the import_apply_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> import_apply_with_http_info(import_apply_request, opts)

```ruby
begin
  # Add reviewed links to the page as link blocks; replaceExisting first deletes every link block.
  data, status_code, headers = api_instance.import_apply_with_http_info(import_apply_request, opts)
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
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## import_preview

> Object import_preview(import_preview_request, opts)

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
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Read the links off a public Linktree, Beacons or bio.link page. Writes nothing.
  result = api_instance.import_preview(import_preview_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ImportApi->import_preview: #{e}"
end
```

#### Using the import_preview_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> import_preview_with_http_info(import_preview_request, opts)

```ruby
begin
  # Read the links off a public Linktree, Beacons or bio.link page. Writes nothing.
  data, status_code, headers = api_instance.import_preview_with_http_info(import_preview_request, opts)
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
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

