# LinkyHubApi::TranslationsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**translations_delete**](TranslationsApi.md#translations_delete) | **DELETE** /page/translations/{locale} | Delete a translation. |
| [**translations_list**](TranslationsApi.md#translations_list) | **GET** /page/translations | The main page’s language, its translations, which settings of each block are translatable, and the supported languages. |
| [**translations_save**](TranslationsApi.md#translations_save) | **PUT** /page/translations/{locale} | Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher. |
| [**translations_set_default**](TranslationsApi.md#translations_set_default) | **PUT** /page/locale | Set the language the main page is written in. |


## translations_delete

> Object translations_delete(locale)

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

begin
  # Delete a translation.
  result = api_instance.translations_delete(locale)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_delete: #{e}"
end
```

#### Using the translations_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> translations_delete_with_http_info(locale)

```ruby
begin
  # Delete a translation.
  data, status_code, headers = api_instance.translations_delete_with_http_info(locale)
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

> Object translations_save(locale, translations_save_request)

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

begin
  # Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher.
  result = api_instance.translations_save(locale, translations_save_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_save: #{e}"
end
```

#### Using the translations_save_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> translations_save_with_http_info(locale, translations_save_request)

```ruby
begin
  # Create or change a translation. Only fields sent are changed; isPublished adds it to the language switcher.
  data, status_code, headers = api_instance.translations_save_with_http_info(locale, translations_save_request)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## translations_set_default

> Object translations_set_default(translations_set_default_request)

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

begin
  # Set the language the main page is written in.
  result = api_instance.translations_set_default(translations_set_default_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TranslationsApi->translations_set_default: #{e}"
end
```

#### Using the translations_set_default_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> translations_set_default_with_http_info(translations_set_default_request)

```ruby
begin
  # Set the language the main page is written in.
  data, status_code, headers = api_instance.translations_set_default_with_http_info(translations_set_default_request)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

