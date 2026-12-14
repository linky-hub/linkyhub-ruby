# LinkyHubApi::DraftsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**drafts_discard**](DraftsApi.md#drafts_discard) | **DELETE** /pages/{pageId}/draft | Throw the draft away. The live page is unchanged. |
| [**drafts_get**](DraftsApi.md#drafts_get) | **GET** /pages/{pageId}/draft | The page’s unpublished draft (theme and blocks). With no draft, the live page, as the starting point for one; exists says which. |
| [**drafts_preview**](DraftsApi.md#drafts_preview) | **GET** /pages/{pageId}/draft/preview | A signed link that renders the draft (or the live page if there is none) for 24 hours. Anyone with the link can view it; it is never indexed. |
| [**drafts_publish**](DraftsApi.md#drafts_publish) | **POST** /pages/{pageId}/draft/publish | Copy the draft onto the live page in one step and clear it. The previous live page is saved as a revision (returned), so this can be undone. If the live page changed after the draft was started, answers 409 conflict with details { since, diff } (what changed live) and publishes nothing; send force: true to publish anyway. Does not change whether the page is online: see pages.publish. |
| [**drafts_revoke_previews**](DraftsApi.md#drafts_revoke_previews) | **POST** /pages/{pageId}/draft/preview/revoke | Revokes every preview link issued so far for this page; links made afterwards work as usual. |
| [**drafts_save**](DraftsApi.md#drafts_save) | **PUT** /pages/{pageId}/draft | Write the draft without touching the live page. Send theme, blocks, profile, seo or any mix; what you omit is kept from the current draft (or the live page). Blocks are the whole ordered list: keep an existing block by sending its id. Profile and seo are merged field by field and set on the live page when the draft is published (same shapes as page-as-code). |


## drafts_discard

> Object drafts_discard(page_id, opts)

Throw the draft away. The live page is unchanged.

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

api_instance = LinkyHubApi::DraftsApi.new
page_id = 'page_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Throw the draft away. The live page is unchanged.
  result = api_instance.drafts_discard(page_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DraftsApi->drafts_discard: #{e}"
end
```

#### Using the drafts_discard_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> drafts_discard_with_http_info(page_id, opts)

```ruby
begin
  # Throw the draft away. The live page is unchanged.
  data, status_code, headers = api_instance.drafts_discard_with_http_info(page_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DraftsApi->drafts_discard_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## drafts_get

> Object drafts_get(page_id)

The page’s unpublished draft (theme and blocks). With no draft, the live page, as the starting point for one; exists says which.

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

api_instance = LinkyHubApi::DraftsApi.new
page_id = 'page_id_example' # String | 

begin
  # The page’s unpublished draft (theme and blocks). With no draft, the live page, as the starting point for one; exists says which.
  result = api_instance.drafts_get(page_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DraftsApi->drafts_get: #{e}"
end
```

#### Using the drafts_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> drafts_get_with_http_info(page_id)

```ruby
begin
  # The page’s unpublished draft (theme and blocks). With no draft, the live page, as the starting point for one; exists says which.
  data, status_code, headers = api_instance.drafts_get_with_http_info(page_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DraftsApi->drafts_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## drafts_preview

> Object drafts_preview(page_id)

A signed link that renders the draft (or the live page if there is none) for 24 hours. Anyone with the link can view it; it is never indexed.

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

api_instance = LinkyHubApi::DraftsApi.new
page_id = 'page_id_example' # String | 

begin
  # A signed link that renders the draft (or the live page if there is none) for 24 hours. Anyone with the link can view it; it is never indexed.
  result = api_instance.drafts_preview(page_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DraftsApi->drafts_preview: #{e}"
end
```

#### Using the drafts_preview_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> drafts_preview_with_http_info(page_id)

```ruby
begin
  # A signed link that renders the draft (or the live page if there is none) for 24 hours. Anyone with the link can view it; it is never indexed.
  data, status_code, headers = api_instance.drafts_preview_with_http_info(page_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DraftsApi->drafts_preview_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## drafts_publish

> Object drafts_publish(page_id, drafts_publish_request, opts)

Copy the draft onto the live page in one step and clear it. The previous live page is saved as a revision (returned), so this can be undone. If the live page changed after the draft was started, answers 409 conflict with details { since, diff } (what changed live) and publishes nothing; send force: true to publish anyway. Does not change whether the page is online: see pages.publish.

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

api_instance = LinkyHubApi::DraftsApi.new
page_id = 'page_id_example' # String | 
drafts_publish_request = LinkyHubApi::DraftsPublishRequest.new # DraftsPublishRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Copy the draft onto the live page in one step and clear it. The previous live page is saved as a revision (returned), so this can be undone. If the live page changed after the draft was started, answers 409 conflict with details { since, diff } (what changed live) and publishes nothing; send force: true to publish anyway. Does not change whether the page is online: see pages.publish.
  result = api_instance.drafts_publish(page_id, drafts_publish_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DraftsApi->drafts_publish: #{e}"
end
```

#### Using the drafts_publish_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> drafts_publish_with_http_info(page_id, drafts_publish_request, opts)

```ruby
begin
  # Copy the draft onto the live page in one step and clear it. The previous live page is saved as a revision (returned), so this can be undone. If the live page changed after the draft was started, answers 409 conflict with details { since, diff } (what changed live) and publishes nothing; send force: true to publish anyway. Does not change whether the page is online: see pages.publish.
  data, status_code, headers = api_instance.drafts_publish_with_http_info(page_id, drafts_publish_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DraftsApi->drafts_publish_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **drafts_publish_request** | [**DraftsPublishRequest**](DraftsPublishRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## drafts_revoke_previews

> Object drafts_revoke_previews(page_id, opts)

Revokes every preview link issued so far for this page; links made afterwards work as usual.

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

api_instance = LinkyHubApi::DraftsApi.new
page_id = 'page_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Revokes every preview link issued so far for this page; links made afterwards work as usual.
  result = api_instance.drafts_revoke_previews(page_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DraftsApi->drafts_revoke_previews: #{e}"
end
```

#### Using the drafts_revoke_previews_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> drafts_revoke_previews_with_http_info(page_id, opts)

```ruby
begin
  # Revokes every preview link issued so far for this page; links made afterwards work as usual.
  data, status_code, headers = api_instance.drafts_revoke_previews_with_http_info(page_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DraftsApi->drafts_revoke_previews_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## drafts_save

> Object drafts_save(page_id, drafts_save_request, opts)

Write the draft without touching the live page. Send theme, blocks, profile, seo or any mix; what you omit is kept from the current draft (or the live page). Blocks are the whole ordered list: keep an existing block by sending its id. Profile and seo are merged field by field and set on the live page when the draft is published (same shapes as page-as-code).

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

api_instance = LinkyHubApi::DraftsApi.new
page_id = 'page_id_example' # String | 
drafts_save_request = LinkyHubApi::DraftsSaveRequest.new # DraftsSaveRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Write the draft without touching the live page. Send theme, blocks, profile, seo or any mix; what you omit is kept from the current draft (or the live page). Blocks are the whole ordered list: keep an existing block by sending its id. Profile and seo are merged field by field and set on the live page when the draft is published (same shapes as page-as-code).
  result = api_instance.drafts_save(page_id, drafts_save_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DraftsApi->drafts_save: #{e}"
end
```

#### Using the drafts_save_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> drafts_save_with_http_info(page_id, drafts_save_request, opts)

```ruby
begin
  # Write the draft without touching the live page. Send theme, blocks, profile, seo or any mix; what you omit is kept from the current draft (or the live page). Blocks are the whole ordered list: keep an existing block by sending its id. Profile and seo are merged field by field and set on the live page when the draft is published (same shapes as page-as-code).
  data, status_code, headers = api_instance.drafts_save_with_http_info(page_id, drafts_save_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DraftsApi->drafts_save_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **drafts_save_request** | [**DraftsSaveRequest**](DraftsSaveRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

