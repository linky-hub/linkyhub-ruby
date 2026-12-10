# LinkyHubApi::PagesApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**pages_apply_template**](PagesApi.md#pages_apply_template) | **POST** /pages/{pageId}/template | Replace a page’s theme and blocks with a template’s. The old page is kept as a revision. |
| [**pages_list**](PagesApi.md#pages_list) | **GET** /pages | The creator’s pages and the blocks on each, in display order. |
| [**pages_lock**](PagesApi.md#pages_lock) | **PUT** /pages/{pageId}/lock | Password-protect a page. Omit password to change only the hint; null removes the lock. |
| [**pages_main**](PagesApi.md#pages_main) | **GET** /page | The main page in editing order, with its blocks and links. |
| [**pages_publish**](PagesApi.md#pages_publish) | **POST** /pages/{pageId}/publish | Put a page on the public internet. |
| [**pages_settings**](PagesApi.md#pages_settings) | **GET** /pages/{pageId}/settings | A page’s search title and description, custom CSS, branding, password lock and per-block audiences. |
| [**pages_theme**](PagesApi.md#pages_theme) | **PUT** /pages/{pageId}/theme | Replace a page’s theme: layout, colours, background and font, as pages.main returns it. |
| [**pages_unpublish**](PagesApi.md#pages_unpublish) | **POST** /pages/{pageId}/unpublish | Take a page offline. |
| [**pages_update**](PagesApi.md#pages_update) | **PATCH** /pages/{pageId} | Change a page’s search title and description, custom CSS (Pro), or hide Linky Hub branding (Pro). |


## pages_apply_template

> Object pages_apply_template(page_id, pages_apply_template_request)

Replace a page’s theme and blocks with a template’s. The old page is kept as a revision.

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

begin
  # Replace a page’s theme and blocks with a template’s. The old page is kept as a revision.
  result = api_instance.pages_apply_template(page_id, pages_apply_template_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_apply_template: #{e}"
end
```

#### Using the pages_apply_template_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_apply_template_with_http_info(page_id, pages_apply_template_request)

```ruby
begin
  # Replace a page’s theme and blocks with a template’s. The old page is kept as a revision.
  data, status_code, headers = api_instance.pages_apply_template_with_http_info(page_id, pages_apply_template_request)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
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

> Object pages_lock(page_id, pages_lock_request)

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

begin
  # Password-protect a page. Omit password to change only the hint; null removes the lock.
  result = api_instance.pages_lock(page_id, pages_lock_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_lock: #{e}"
end
```

#### Using the pages_lock_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_lock_with_http_info(page_id, pages_lock_request)

```ruby
begin
  # Password-protect a page. Omit password to change only the hint; null removes the lock.
  data, status_code, headers = api_instance.pages_lock_with_http_info(page_id, pages_lock_request)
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


## pages_publish

> Object pages_publish(page_id)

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

begin
  # Put a page on the public internet.
  result = api_instance.pages_publish(page_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_publish: #{e}"
end
```

#### Using the pages_publish_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_publish_with_http_info(page_id)

```ruby
begin
  # Put a page on the public internet.
  data, status_code, headers = api_instance.pages_publish_with_http_info(page_id)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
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

> Object pages_theme(page_id, pages_theme_request)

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

begin
  # Replace a page’s theme: layout, colours, background and font, as pages.main returns it.
  result = api_instance.pages_theme(page_id, pages_theme_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_theme: #{e}"
end
```

#### Using the pages_theme_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_theme_with_http_info(page_id, pages_theme_request)

```ruby
begin
  # Replace a page’s theme: layout, colours, background and font, as pages.main returns it.
  data, status_code, headers = api_instance.pages_theme_with_http_info(page_id, pages_theme_request)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## pages_unpublish

> Object pages_unpublish(page_id)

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

begin
  # Take a page offline.
  result = api_instance.pages_unpublish(page_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_unpublish: #{e}"
end
```

#### Using the pages_unpublish_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_unpublish_with_http_info(page_id)

```ruby
begin
  # Take a page offline.
  data, status_code, headers = api_instance.pages_unpublish_with_http_info(page_id)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## pages_update

> Object pages_update(page_id, pages_update_request)

Change a page’s search title and description, custom CSS (Pro), or hide Linky Hub branding (Pro).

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

begin
  # Change a page’s search title and description, custom CSS (Pro), or hide Linky Hub branding (Pro).
  result = api_instance.pages_update(page_id, pages_update_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PagesApi->pages_update: #{e}"
end
```

#### Using the pages_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> pages_update_with_http_info(page_id, pages_update_request)

```ruby
begin
  # Change a page’s search title and description, custom CSS (Pro), or hide Linky Hub branding (Pro).
  data, status_code, headers = api_instance.pages_update_with_http_info(page_id, pages_update_request)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

