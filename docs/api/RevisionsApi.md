# LinkyHubApi::RevisionsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**revisions_diff**](RevisionsApi.md#revisions_diff) | **GET** /pages/{pageId}/revisions/{revisionId}/diff | What restoring this revision would change: theme keys with before/after, blocks added, removed, changed (which fields) and whether the order differs. |
| [**revisions_get**](RevisionsApi.md#revisions_get) | **GET** /pages/{pageId}/revisions/{revisionId} | One revision: its theme and blocks. |
| [**revisions_list**](RevisionsApi.md#revisions_list) | **GET** /pages/{pageId}/revisions | Saved versions of the page, newest first: taken on publish, before a template, import, restore or draft publish. |
| [**revisions_restore**](RevisionsApi.md#revisions_restore) | **POST** /pages/{pageId}/revisions/{revisionId}/restore | Put a revision back on the live page (saving the current one as a revision first), or into the draft with toDraft. |


## revisions_diff

> Object revisions_diff(page_id, revision_id, opts)

What restoring this revision would change: theme keys with before/after, blocks added, removed, changed (which fields) and whether the order differs.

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

api_instance = LinkyHubApi::RevisionsApi.new
page_id = 'page_id_example' # String | 
revision_id = 'revision_id_example' # String | 
opts = {
  against: 'against_example' # String | 
}

begin
  # What restoring this revision would change: theme keys with before/after, blocks added, removed, changed (which fields) and whether the order differs.
  result = api_instance.revisions_diff(page_id, revision_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling RevisionsApi->revisions_diff: #{e}"
end
```

#### Using the revisions_diff_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> revisions_diff_with_http_info(page_id, revision_id, opts)

```ruby
begin
  # What restoring this revision would change: theme keys with before/after, blocks added, removed, changed (which fields) and whether the order differs.
  data, status_code, headers = api_instance.revisions_diff_with_http_info(page_id, revision_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling RevisionsApi->revisions_diff_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **revision_id** | **String** |  |  |
| **against** | **String** |  | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## revisions_get

> Object revisions_get(page_id, revision_id)

One revision: its theme and blocks.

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

api_instance = LinkyHubApi::RevisionsApi.new
page_id = 'page_id_example' # String | 
revision_id = 'revision_id_example' # String | 

begin
  # One revision: its theme and blocks.
  result = api_instance.revisions_get(page_id, revision_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling RevisionsApi->revisions_get: #{e}"
end
```

#### Using the revisions_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> revisions_get_with_http_info(page_id, revision_id)

```ruby
begin
  # One revision: its theme and blocks.
  data, status_code, headers = api_instance.revisions_get_with_http_info(page_id, revision_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling RevisionsApi->revisions_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **revision_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## revisions_list

> <PagesList200Response> revisions_list(page_id, opts)

Saved versions of the page, newest first: taken on publish, before a template, import, restore or draft publish.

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

api_instance = LinkyHubApi::RevisionsApi.new
page_id = 'page_id_example' # String | 
opts = {
  limit: 56 # Integer | 
}

begin
  # Saved versions of the page, newest first: taken on publish, before a template, import, restore or draft publish.
  result = api_instance.revisions_list(page_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling RevisionsApi->revisions_list: #{e}"
end
```

#### Using the revisions_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> revisions_list_with_http_info(page_id, opts)

```ruby
begin
  # Saved versions of the page, newest first: taken on publish, before a template, import, restore or draft publish.
  data, status_code, headers = api_instance.revisions_list_with_http_info(page_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling RevisionsApi->revisions_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **limit** | **Integer** |  | [optional] |

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## revisions_restore

> Object revisions_restore(page_id, revision_id, revisions_restore_request, opts)

Put a revision back on the live page (saving the current one as a revision first), or into the draft with toDraft.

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

api_instance = LinkyHubApi::RevisionsApi.new
page_id = 'page_id_example' # String | 
revision_id = 'revision_id_example' # String | 
revisions_restore_request = LinkyHubApi::RevisionsRestoreRequest.new # RevisionsRestoreRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Put a revision back on the live page (saving the current one as a revision first), or into the draft with toDraft.
  result = api_instance.revisions_restore(page_id, revision_id, revisions_restore_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling RevisionsApi->revisions_restore: #{e}"
end
```

#### Using the revisions_restore_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> revisions_restore_with_http_info(page_id, revision_id, revisions_restore_request, opts)

```ruby
begin
  # Put a revision back on the live page (saving the current one as a revision first), or into the draft with toDraft.
  data, status_code, headers = api_instance.revisions_restore_with_http_info(page_id, revision_id, revisions_restore_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling RevisionsApi->revisions_restore_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **revision_id** | **String** |  |  |
| **revisions_restore_request** | [**RevisionsRestoreRequest**](RevisionsRestoreRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

