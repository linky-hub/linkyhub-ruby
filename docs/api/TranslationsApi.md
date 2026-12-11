# LinkyHubApi::TranslationsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**translations_delete**](TranslationsApi.md#translations_delete) | **DELETE** /page/translations/{locale} | Delete a translation. |
| [**translations_get_block**](TranslationsApi.md#translations_get_block) | **GET** /page/translations/{locale}/blocks/{blockId} | One block’s override in one language, with the keys it may hold: text, media (URL/image swaps) and list items by index (e.g. FAQ items[i].question). |
| [**translations_list**](TranslationsApi.md#translations_list) | **GET** /page/translations | The main page’s language, its translations, which settings of each block are translatable, and the supported languages. |
| [**translations_save**](TranslationsApi.md#translations_save) | **PUT** /page/translations/{locale} | Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher. |
| [**translations_set_block**](TranslationsApi.md#translations_set_block) | **PUT** /page/translations/{locale}/blocks/{blockId} | Replace one block’s override in one language: translated text, swapped URLs/images (kept only if the block still validates), list items by index ({ items: [{ question, answer }] }), and _hidden: true to hide the block in that language. null removes it. Creates the translation unpublished if needed. |
| [**translations_set_default**](TranslationsApi.md#translations_set_default) | **PUT** /page/locale | Set the language the main page is written in. |


## translations_delete

> Object translations_delete(locale, opts)

Delete a translation.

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

api_instance = LinkyHubApi::TranslationsApi.new
locale = 'locale_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Delete a translation.
  result = api_instance.translations_delete(locale, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_delete: #{e}"
end
```

#### Using the translations_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> translations_delete_with_http_info(locale, opts)

```ruby
begin
  # Delete a translation.
  data, status_code, headers = api_instance.translations_delete_with_http_info(locale, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **locale** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## translations_get_block

> Object translations_get_block(locale, block_id)

One block’s override in one language, with the keys it may hold: text, media (URL/image swaps) and list items by index (e.g. FAQ items[i].question).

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

api_instance = LinkyHubApi::TranslationsApi.new
locale = 'locale_example' # String | 
block_id = 'block_id_example' # String | 

begin
  # One block’s override in one language, with the keys it may hold: text, media (URL/image swaps) and list items by index (e.g. FAQ items[i].question).
  result = api_instance.translations_get_block(locale, block_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_get_block: #{e}"
end
```

#### Using the translations_get_block_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> translations_get_block_with_http_info(locale, block_id)

```ruby
begin
  # One block’s override in one language, with the keys it may hold: text, media (URL/image swaps) and list items by index (e.g. FAQ items[i].question).
  data, status_code, headers = api_instance.translations_get_block_with_http_info(locale, block_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_get_block_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **locale** | **String** |  |  |
| **block_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## translations_list

> <PagesList200Response> translations_list

The main page’s language, its translations, which settings of each block are translatable, and the supported languages.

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

api_instance = LinkyHubApi::TranslationsApi.new

begin
  # The main page’s language, its translations, which settings of each block are translatable, and the supported languages.
  result = api_instance.translations_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_list: #{e}"
end
```

#### Using the translations_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> translations_list_with_http_info

```ruby
begin
  # The main page’s language, its translations, which settings of each block are translatable, and the supported languages.
  data, status_code, headers = api_instance.translations_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_list_with_http_info: #{e}"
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


## translations_save

> Object translations_save(locale, translations_save_request, opts)

Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher.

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

api_instance = LinkyHubApi::TranslationsApi.new
locale = 'locale_example' # String | 
translations_save_request = LinkyHubApi::TranslationsSaveRequest.new # TranslationsSaveRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher.
  result = api_instance.translations_save(locale, translations_save_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_save: #{e}"
end
```

#### Using the translations_save_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> translations_save_with_http_info(locale, translations_save_request, opts)

```ruby
begin
  # Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher.
  data, status_code, headers = api_instance.translations_save_with_http_info(locale, translations_save_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_save_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **locale** | **String** |  |  |
| **translations_save_request** | [**TranslationsSaveRequest**](TranslationsSaveRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## translations_set_block

> Object translations_set_block(locale, block_id, translations_set_block_request, opts)

Replace one block’s override in one language: translated text, swapped URLs/images (kept only if the block still validates), list items by index ({ items: [{ question, answer }] }), and _hidden: true to hide the block in that language. null removes it. Creates the translation unpublished if needed.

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

api_instance = LinkyHubApi::TranslationsApi.new
locale = 'locale_example' # String | 
block_id = 'block_id_example' # String | 
translations_set_block_request = LinkyHubApi::TranslationsSetBlockRequest.new({overrides: { ... }}) # TranslationsSetBlockRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Replace one block’s override in one language: translated text, swapped URLs/images (kept only if the block still validates), list items by index ({ items: [{ question, answer }] }), and _hidden: true to hide the block in that language. null removes it. Creates the translation unpublished if needed.
  result = api_instance.translations_set_block(locale, block_id, translations_set_block_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_set_block: #{e}"
end
```

#### Using the translations_set_block_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> translations_set_block_with_http_info(locale, block_id, translations_set_block_request, opts)

```ruby
begin
  # Replace one block’s override in one language: translated text, swapped URLs/images (kept only if the block still validates), list items by index ({ items: [{ question, answer }] }), and _hidden: true to hide the block in that language. null removes it. Creates the translation unpublished if needed.
  data, status_code, headers = api_instance.translations_set_block_with_http_info(locale, block_id, translations_set_block_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_set_block_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **locale** | **String** |  |  |
| **block_id** | **String** |  |  |
| **translations_set_block_request** | [**TranslationsSetBlockRequest**](TranslationsSetBlockRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## translations_set_default

> Object translations_set_default(translations_set_default_request, opts)

Set the language the main page is written in.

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

api_instance = LinkyHubApi::TranslationsApi.new
translations_set_default_request = LinkyHubApi::TranslationsSetDefaultRequest.new({locale: 'locale_example'}) # TranslationsSetDefaultRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Set the language the main page is written in.
  result = api_instance.translations_set_default(translations_set_default_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_set_default: #{e}"
end
```

#### Using the translations_set_default_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> translations_set_default_with_http_info(translations_set_default_request, opts)

```ruby
begin
  # Set the language the main page is written in.
  data, status_code, headers = api_instance.translations_set_default_with_http_info(translations_set_default_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_set_default_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **translations_set_default_request** | [**TranslationsSetDefaultRequest**](TranslationsSetDefaultRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

