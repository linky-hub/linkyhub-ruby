# LinkyHubApi::PagesApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**pages_apply**](PagesApi.md#pages_apply) | **POST** /pages/{pageId}/apply | Make the page match a spec in one transaction, keeping the old page as a revision (draft: true writes blocks, theme, profile and SEO to the draft and returns previewUrl and draftUpdatedAt; site and settings are live-only and come back in warnings). Applying the same spec twice changes nothing. |
| [**pages_apply_template**](PagesApi.md#pages_apply_template) | **POST** /pages/{pageId}/template | Replace a page’s theme and blocks with a template’s (mode full, the default), or only its design (mode themeOnly). The old page is kept as a revision. |
| [**pages_click_webhook_get**](PagesApi.md#pages_click_webhook_get) | **GET** /pages/{pageId}/click-webhook | The page’s outgoing click webhook: its URL, and the secret masked (null when none). |
| [**pages_click_webhook_rotate**](PagesApi.md#pages_click_webhook_rotate) | **POST** /pages/{pageId}/click-webhook/rotate | Replace the click webhook’s secret; the new one is returned once and the old one stops working. |
| [**pages_click_webhook_set**](PagesApi.md#pages_click_webhook_set) | **PUT** /pages/{pageId}/click-webhook | Send link clicks on this page to your URL, batched (POST JSON {event:\&quot;link.clicked\&quot;, events:[{pageId, blockId, blockKey, url, referrer, country, device, ts}]}), signed Standard Webhooks style (webhook-id, webhook-timestamp, webhook-signature: v1,&lt;base64 HMAC-SHA256 of id.timestamp.body&gt;; reject timestamps over 5 minutes off). The body-only x-linkyhub-signature: sha256&#x3D;&lt;hex&gt; is deprecated. A new secret is returned in full once; null url removes the webhook. |
| [**pages_click_webhook_test**](PagesApi.md#pages_click_webhook_test) | **POST** /pages/{pageId}/click-webhook/test | Send one sample signed link.clicked batch to the webhook now and report the HTTP status it got. |
| [**pages_export**](PagesApi.md#pages_export) | **GET** /pages/{pageId}/export | The live page as a spec. Blocks without a key are given one (&#x60;link-1&#x60;, …) and it is saved, so applying the export changes nothing. |
| [**pages_list**](PagesApi.md#pages_list) | **GET** /pages | The creator’s pages and the blocks on each, in display order. |
| [**pages_lock**](PagesApi.md#pages_lock) | **PUT** /pages/{pageId}/lock | Password-protect a page. Omit password to change only the hint; null removes the lock. |
| [**pages_main**](PagesApi.md#pages_main) | **GET** /page | The main page in editing order, with its blocks and links. |
| [**pages_motion**](PagesApi.md#pages_motion) | **PUT** /pages/{pageId}/motion | Page motion: level (none, subtle, full; reduced-motion visitors always get none), reveal blocks on scroll, scroll progress bar, a skippable intro, a desktop cursor (dot, ring, glow, emoji), a cursor trail and a light/dark switch. Replaces the whole set; omitted keys are off. |
| [**pages_plan**](PagesApi.md#pages_plan) | **POST** /pages/{pageId}/plan | What applying a spec would change, block by block (matched by key), without changing anything. 422 lists every invalid path. |
| [**pages_publish**](PagesApi.md#pages_publish) | **POST** /pages/{pageId}/publish | Put a page on the public internet. |
| [**pages_render**](PagesApi.md#pages_render) | **GET** /pages/{pageId}/render | The page as an image (PNG or WebP bytes; over MCP, image content): draft or live, at a viewport width, full height or cropped, light or dark. A still frame: no motion, animated backgrounds as a representative frame, embeds as their poster. Rendered server-side without a browser; cached for a day per page version and parameters. Rate-limited on cache misses. |
| [**pages_responsive**](PagesApi.md#pages_responsive) | **PUT** /pages/{pageId}/responsive | Theme per device (mobile &lt; 768px ≤ desktop): a different background (type, colour, image, video, config), type scale (nameSize, bodySize, buttonSize, headingSize, bioSize, captionSize, headingWeight, headingLetterSpacing, lineHeight, letterSpacing) and content maxWidth. Replaces the whole overlay; {} clears it. Applied with CSS, so cached pages are right on first paint. |
| [**pages_settings**](PagesApi.md#pages_settings) | **GET** /pages/{pageId}/settings | A page’s search title and description, custom CSS, branding, password lock and per-block audiences. |
| [**pages_theme**](PagesApi.md#pages_theme) | **PUT** /pages/{pageId}/theme | Replace a page’s theme: layout, colours, background and font, as pages.main returns it. |
| [**pages_unpublish**](PagesApi.md#pages_unpublish) | **POST** /pages/{pageId}/unpublish | Take a page offline. |
| [**pages_update**](PagesApi.md#pages_update) | **PATCH** /pages/{pageId} | Change a page’s search title, description and share image (ogImageUrl), link defaults (rel/SEO, direct vs tracked routing, UTM template), custom CSS (Pro), or hide Linky Hub branding (Pro). |


## pages_apply

> Object pages_apply(page_id, pages_apply_request, opts)

Make the page match a spec in one transaction, keeping the old page as a revision (draft: true writes blocks, theme, profile and SEO to the draft and returns previewUrl and draftUpdatedAt; site and settings are live-only and come back in warnings). Applying the same spec twice changes nothing.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
pages_apply_request = LinkyHubApi::PagesApplyRequest.new({spec: LinkyHubApi::PagesApplyRequestSpec.new({blocks: [LinkyHubApi::PagesPlanRequestBlocksInner.new({key: 'key_example', type: 'type_example'})]})}) # PagesApplyRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Make the page match a spec in one transaction, keeping the old page as a revision (draft: true writes blocks, theme, profile and SEO to the draft and returns previewUrl and draftUpdatedAt; site and settings are live-only and come back in warnings). Applying the same spec twice changes nothing.
  result = api_instance.pages_apply(page_id, pages_apply_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_apply: #{e}"
end
```

#### Using the pages_apply_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_apply_with_http_info(page_id, pages_apply_request, opts)

```ruby
begin
  # Make the page match a spec in one transaction, keeping the old page as a revision (draft: true writes blocks, theme, profile and SEO to the draft and returns previewUrl and draftUpdatedAt; site and settings are live-only and come back in warnings). Applying the same spec twice changes nothing.
  data, status_code, headers = api_instance.pages_apply_with_http_info(page_id, pages_apply_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_apply_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **pages_apply_request** | [**PagesApplyRequest**](PagesApplyRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## pages_apply_template

> Object pages_apply_template(page_id, pages_apply_template_request, opts)

Replace a page’s theme and blocks with a template’s (mode full, the default), or only its design (mode themeOnly). The old page is kept as a revision.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
pages_apply_template_request = LinkyHubApi::PagesApplyTemplateRequest.new({template_id: 'template_id_example'}) # PagesApplyTemplateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Replace a page’s theme and blocks with a template’s (mode full, the default), or only its design (mode themeOnly). The old page is kept as a revision.
  result = api_instance.pages_apply_template(page_id, pages_apply_template_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_apply_template: #{e}"
end
```

#### Using the pages_apply_template_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_apply_template_with_http_info(page_id, pages_apply_template_request, opts)

```ruby
begin
  # Replace a page’s theme and blocks with a template’s (mode full, the default), or only its design (mode themeOnly). The old page is kept as a revision.
  data, status_code, headers = api_instance.pages_apply_template_with_http_info(page_id, pages_apply_template_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_apply_template_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **pages_apply_template_request** | [**PagesApplyTemplateRequest**](PagesApplyTemplateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## pages_click_webhook_get

> Object pages_click_webhook_get(page_id)

The page’s outgoing click webhook: its URL, and the secret masked (null when none).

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 

begin
  # The page’s outgoing click webhook: its URL, and the secret masked (null when none).
  result = api_instance.pages_click_webhook_get(page_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_click_webhook_get: #{e}"
end
```

#### Using the pages_click_webhook_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_click_webhook_get_with_http_info(page_id)

```ruby
begin
  # The page’s outgoing click webhook: its URL, and the secret masked (null when none).
  data, status_code, headers = api_instance.pages_click_webhook_get_with_http_info(page_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_click_webhook_get_with_http_info: #{e}"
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


## pages_click_webhook_rotate

> Object pages_click_webhook_rotate(page_id, opts)

Replace the click webhook’s secret; the new one is returned once and the old one stops working.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Replace the click webhook’s secret; the new one is returned once and the old one stops working.
  result = api_instance.pages_click_webhook_rotate(page_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_click_webhook_rotate: #{e}"
end
```

#### Using the pages_click_webhook_rotate_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_click_webhook_rotate_with_http_info(page_id, opts)

```ruby
begin
  # Replace the click webhook’s secret; the new one is returned once and the old one stops working.
  data, status_code, headers = api_instance.pages_click_webhook_rotate_with_http_info(page_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_click_webhook_rotate_with_http_info: #{e}"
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


## pages_click_webhook_set

> Object pages_click_webhook_set(page_id, pages_click_webhook_set_request, opts)

Send link clicks on this page to your URL, batched (POST JSON {event:\"link.clicked\", events:[{pageId, blockId, blockKey, url, referrer, country, device, ts}]}), signed Standard Webhooks style (webhook-id, webhook-timestamp, webhook-signature: v1,<base64 HMAC-SHA256 of id.timestamp.body>; reject timestamps over 5 minutes off). The body-only x-linkyhub-signature: sha256=<hex> is deprecated. A new secret is returned in full once; null url removes the webhook.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
pages_click_webhook_set_request = LinkyHubApi::PagesClickWebhookSetRequest.new({url: 'url_example'}) # PagesClickWebhookSetRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Send link clicks on this page to your URL, batched (POST JSON {event:\"link.clicked\", events:[{pageId, blockId, blockKey, url, referrer, country, device, ts}]}), signed Standard Webhooks style (webhook-id, webhook-timestamp, webhook-signature: v1,<base64 HMAC-SHA256 of id.timestamp.body>; reject timestamps over 5 minutes off). The body-only x-linkyhub-signature: sha256=<hex> is deprecated. A new secret is returned in full once; null url removes the webhook.
  result = api_instance.pages_click_webhook_set(page_id, pages_click_webhook_set_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_click_webhook_set: #{e}"
end
```

#### Using the pages_click_webhook_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_click_webhook_set_with_http_info(page_id, pages_click_webhook_set_request, opts)

```ruby
begin
  # Send link clicks on this page to your URL, batched (POST JSON {event:\"link.clicked\", events:[{pageId, blockId, blockKey, url, referrer, country, device, ts}]}), signed Standard Webhooks style (webhook-id, webhook-timestamp, webhook-signature: v1,<base64 HMAC-SHA256 of id.timestamp.body>; reject timestamps over 5 minutes off). The body-only x-linkyhub-signature: sha256=<hex> is deprecated. A new secret is returned in full once; null url removes the webhook.
  data, status_code, headers = api_instance.pages_click_webhook_set_with_http_info(page_id, pages_click_webhook_set_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_click_webhook_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **pages_click_webhook_set_request** | [**PagesClickWebhookSetRequest**](PagesClickWebhookSetRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## pages_click_webhook_test

> Object pages_click_webhook_test(page_id, opts)

Send one sample signed link.clicked batch to the webhook now and report the HTTP status it got.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Send one sample signed link.clicked batch to the webhook now and report the HTTP status it got.
  result = api_instance.pages_click_webhook_test(page_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_click_webhook_test: #{e}"
end
```

#### Using the pages_click_webhook_test_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_click_webhook_test_with_http_info(page_id, opts)

```ruby
begin
  # Send one sample signed link.clicked batch to the webhook now and report the HTTP status it got.
  data, status_code, headers = api_instance.pages_click_webhook_test_with_http_info(page_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_click_webhook_test_with_http_info: #{e}"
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


## pages_export

> Object pages_export(page_id)

The live page as a spec. Blocks without a key are given one (`link-1`, …) and it is saved, so applying the export changes nothing.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 

begin
  # The live page as a spec. Blocks without a key are given one (`link-1`, …) and it is saved, so applying the export changes nothing.
  result = api_instance.pages_export(page_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_export: #{e}"
end
```

#### Using the pages_export_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_export_with_http_info(page_id)

```ruby
begin
  # The live page as a spec. Blocks without a key are given one (`link-1`, …) and it is saved, so applying the export changes nothing.
  data, status_code, headers = api_instance.pages_export_with_http_info(page_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_export_with_http_info: #{e}"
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


## pages_list

> <PagesList200Response> pages_list

The creator’s pages and the blocks on each, in display order.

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

api_instance = LinkyHubApi::PagesApi.new

begin
  # The creator’s pages and the blocks on each, in display order.
  result = api_instance.pages_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_list: #{e}"
end
```

#### Using the pages_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> pages_list_with_http_info

```ruby
begin
  # The creator’s pages and the blocks on each, in display order.
  data, status_code, headers = api_instance.pages_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_list_with_http_info: #{e}"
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


## pages_lock

> Object pages_lock(page_id, pages_lock_request, opts)

Password-protect a page. Omit password to change only the hint; null removes the lock.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
pages_lock_request = LinkyHubApi::PagesLockRequest.new # PagesLockRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Password-protect a page. Omit password to change only the hint; null removes the lock.
  result = api_instance.pages_lock(page_id, pages_lock_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_lock: #{e}"
end
```

#### Using the pages_lock_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_lock_with_http_info(page_id, pages_lock_request, opts)

```ruby
begin
  # Password-protect a page. Omit password to change only the hint; null removes the lock.
  data, status_code, headers = api_instance.pages_lock_with_http_info(page_id, pages_lock_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_lock_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **pages_lock_request** | [**PagesLockRequest**](PagesLockRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## pages_main

> Object pages_main

The main page in editing order, with its blocks and links.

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

api_instance = LinkyHubApi::PagesApi.new

begin
  # The main page in editing order, with its blocks and links.
  result = api_instance.pages_main
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_main: #{e}"
end
```

#### Using the pages_main_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_main_with_http_info

```ruby
begin
  # The main page in editing order, with its blocks and links.
  data, status_code, headers = api_instance.pages_main_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_main_with_http_info: #{e}"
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


## pages_motion

> Object pages_motion(page_id, pages_motion_request, opts)

Page motion: level (none, subtle, full; reduced-motion visitors always get none), reveal blocks on scroll, scroll progress bar, a skippable intro, a desktop cursor (dot, ring, glow, emoji), a cursor trail and a light/dark switch. Replaces the whole set; omitted keys are off.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
pages_motion_request = LinkyHubApi::PagesMotionRequest.new({motion: LinkyHubApi::PagesThemeRequestThemeMotion.new}) # PagesMotionRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Page motion: level (none, subtle, full; reduced-motion visitors always get none), reveal blocks on scroll, scroll progress bar, a skippable intro, a desktop cursor (dot, ring, glow, emoji), a cursor trail and a light/dark switch. Replaces the whole set; omitted keys are off.
  result = api_instance.pages_motion(page_id, pages_motion_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_motion: #{e}"
end
```

#### Using the pages_motion_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_motion_with_http_info(page_id, pages_motion_request, opts)

```ruby
begin
  # Page motion: level (none, subtle, full; reduced-motion visitors always get none), reveal blocks on scroll, scroll progress bar, a skippable intro, a desktop cursor (dot, ring, glow, emoji), a cursor trail and a light/dark switch. Replaces the whole set; omitted keys are off.
  data, status_code, headers = api_instance.pages_motion_with_http_info(page_id, pages_motion_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_motion_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **pages_motion_request** | [**PagesMotionRequest**](PagesMotionRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## pages_plan

> Object pages_plan(page_id, pages_plan_request, opts)

What applying a spec would change, block by block (matched by key), without changing anything. 422 lists every invalid path.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
pages_plan_request = LinkyHubApi::PagesPlanRequest.new({blocks: [LinkyHubApi::PagesPlanRequestBlocksInner.new({key: 'key_example', type: 'type_example'})]}) # PagesPlanRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # What applying a spec would change, block by block (matched by key), without changing anything. 422 lists every invalid path.
  result = api_instance.pages_plan(page_id, pages_plan_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_plan: #{e}"
end
```

#### Using the pages_plan_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_plan_with_http_info(page_id, pages_plan_request, opts)

```ruby
begin
  # What applying a spec would change, block by block (matched by key), without changing anything. 422 lists every invalid path.
  data, status_code, headers = api_instance.pages_plan_with_http_info(page_id, pages_plan_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_plan_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **pages_plan_request** | [**PagesPlanRequest**](PagesPlanRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## pages_publish

> Object pages_publish(page_id, opts)

Put a page on the public internet.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Put a page on the public internet.
  result = api_instance.pages_publish(page_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_publish: #{e}"
end
```

#### Using the pages_publish_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_publish_with_http_info(page_id, opts)

```ruby
begin
  # Put a page on the public internet.
  data, status_code, headers = api_instance.pages_publish_with_http_info(page_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_publish_with_http_info: #{e}"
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


## pages_render

> Object pages_render(page_id, opts)

The page as an image (PNG or WebP bytes; over MCP, image content): draft or live, at a viewport width, full height or cropped, light or dark. A still frame: no motion, animated backgrounds as a representative frame, embeds as their poster. Rendered server-side without a browser; cached for a day per page version and parameters. Rate-limited on cache misses.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
opts = {
  draft: true, # Boolean | 
  width: 56, # Integer | 
  height: 56, # Integer | 
  scheme: 'light', # String | 
  format: 'png', # String | 
  freeze: true # Boolean | 
}

begin
  # The page as an image (PNG or WebP bytes; over MCP, image content): draft or live, at a viewport width, full height or cropped, light or dark. A still frame: no motion, animated backgrounds as a representative frame, embeds as their poster. Rendered server-side without a browser; cached for a day per page version and parameters. Rate-limited on cache misses.
  result = api_instance.pages_render(page_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_render: #{e}"
end
```

#### Using the pages_render_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_render_with_http_info(page_id, opts)

```ruby
begin
  # The page as an image (PNG or WebP bytes; over MCP, image content): draft or live, at a viewport width, full height or cropped, light or dark. A still frame: no motion, animated backgrounds as a representative frame, embeds as their poster. Rendered server-side without a browser; cached for a day per page version and parameters. Rate-limited on cache misses.
  data, status_code, headers = api_instance.pages_render_with_http_info(page_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_render_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **draft** | **Boolean** |  | [optional] |
| **width** | **Integer** |  | [optional] |
| **height** | **Integer** |  | [optional] |
| **scheme** | **String** |  | [optional] |
| **format** | **String** |  | [optional] |
| **freeze** | **Boolean** |  | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## pages_responsive

> Object pages_responsive(page_id, pages_responsive_request, opts)

Theme per device (mobile < 768px ≤ desktop): a different background (type, colour, image, video, config), type scale (nameSize, bodySize, buttonSize, headingSize, bioSize, captionSize, headingWeight, headingLetterSpacing, lineHeight, letterSpacing) and content maxWidth. Replaces the whole overlay; {} clears it. Applied with CSS, so cached pages are right on first paint.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
pages_responsive_request = LinkyHubApi::PagesResponsiveRequest.new({responsive: LinkyHubApi::PagesThemeRequestThemeResponsive.new}) # PagesResponsiveRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Theme per device (mobile < 768px ≤ desktop): a different background (type, colour, image, video, config), type scale (nameSize, bodySize, buttonSize, headingSize, bioSize, captionSize, headingWeight, headingLetterSpacing, lineHeight, letterSpacing) and content maxWidth. Replaces the whole overlay; {} clears it. Applied with CSS, so cached pages are right on first paint.
  result = api_instance.pages_responsive(page_id, pages_responsive_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_responsive: #{e}"
end
```

#### Using the pages_responsive_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_responsive_with_http_info(page_id, pages_responsive_request, opts)

```ruby
begin
  # Theme per device (mobile < 768px ≤ desktop): a different background (type, colour, image, video, config), type scale (nameSize, bodySize, buttonSize, headingSize, bioSize, captionSize, headingWeight, headingLetterSpacing, lineHeight, letterSpacing) and content maxWidth. Replaces the whole overlay; {} clears it. Applied with CSS, so cached pages are right on first paint.
  data, status_code, headers = api_instance.pages_responsive_with_http_info(page_id, pages_responsive_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_responsive_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **pages_responsive_request** | [**PagesResponsiveRequest**](PagesResponsiveRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## pages_settings

> Object pages_settings(page_id)

A page’s search title and description, custom CSS, branding, password lock and per-block audiences.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 

begin
  # A page’s search title and description, custom CSS, branding, password lock and per-block audiences.
  result = api_instance.pages_settings(page_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_settings: #{e}"
end
```

#### Using the pages_settings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_settings_with_http_info(page_id)

```ruby
begin
  # A page’s search title and description, custom CSS, branding, password lock and per-block audiences.
  data, status_code, headers = api_instance.pages_settings_with_http_info(page_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_settings_with_http_info: #{e}"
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


## pages_theme

> Object pages_theme(page_id, pages_theme_request, opts)

Replace a page’s theme: layout, colours, background and font, as pages.main returns it.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
pages_theme_request = LinkyHubApi::PagesThemeRequest.new({theme: LinkyHubApi::PagesThemeRequestTheme.new({background_color: 'background_color_example', text_color: 'text_color_example', button_color: 'button_color_example', accent_color: 'accent_color_example', secondary_color: 'secondary_color_example', font_family: 'font_family_example', font_source: 'system', layout: 'CENTERED', button_style: 'rounded', button_radius: 37, background_type: 'SOLID'})}) # PagesThemeRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Replace a page’s theme: layout, colours, background and font, as pages.main returns it.
  result = api_instance.pages_theme(page_id, pages_theme_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_theme: #{e}"
end
```

#### Using the pages_theme_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_theme_with_http_info(page_id, pages_theme_request, opts)

```ruby
begin
  # Replace a page’s theme: layout, colours, background and font, as pages.main returns it.
  data, status_code, headers = api_instance.pages_theme_with_http_info(page_id, pages_theme_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_theme_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **pages_theme_request** | [**PagesThemeRequest**](PagesThemeRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## pages_unpublish

> Object pages_unpublish(page_id, opts)

Take a page offline.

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Take a page offline.
  result = api_instance.pages_unpublish(page_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_unpublish: #{e}"
end
```

#### Using the pages_unpublish_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_unpublish_with_http_info(page_id, opts)

```ruby
begin
  # Take a page offline.
  data, status_code, headers = api_instance.pages_unpublish_with_http_info(page_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_unpublish_with_http_info: #{e}"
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


## pages_update

> Object pages_update(page_id, pages_update_request, opts)

Change a page’s search title, description and share image (ogImageUrl), link defaults (rel/SEO, direct vs tracked routing, UTM template), custom CSS (Pro), or hide Linky Hub branding (Pro).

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

api_instance = LinkyHubApi::PagesApi.new
page_id = 'page_id_example' # String | 
pages_update_request = LinkyHubApi::PagesUpdateRequest.new # PagesUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Change a page’s search title, description and share image (ogImageUrl), link defaults (rel/SEO, direct vs tracked routing, UTM template), custom CSS (Pro), or hide Linky Hub branding (Pro).
  result = api_instance.pages_update(page_id, pages_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_update: #{e}"
end
```

#### Using the pages_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_update_with_http_info(page_id, pages_update_request, opts)

```ruby
begin
  # Change a page’s search title, description and share image (ogImageUrl), link defaults (rel/SEO, direct vs tracked routing, UTM template), custom CSS (Pro), or hide Linky Hub branding (Pro).
  data, status_code, headers = api_instance.pages_update_with_http_info(page_id, pages_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **pages_update_request** | [**PagesUpdateRequest**](PagesUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

