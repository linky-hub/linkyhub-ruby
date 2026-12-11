# LinkyHubApi::DealsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**deals_create**](DealsApi.md#deals_create) | **POST** /deals | Start tracking a brand deal. |
| [**deals_delete**](DealsApi.md#deals_delete) | **DELETE** /deals/{dealId} | Delete a deal. An invoice raised from it stays. |
| [**deals_get**](DealsApi.md#deals_get) | **GET** /deals/{dealId} | One brand deal with its contact, deliverables and every note. |
| [**deals_invoice**](DealsApi.md#deals_invoice) | **POST** /deals/{dealId}/invoice | Raise a draft invoice from a deal’s brand, contact, value and deliverables. Once per deal. |
| [**deals_list**](DealsApi.md#deals_list) | **GET** /deals | Brand deals, their stage and value. |
| [**deals_notes_create**](DealsApi.md#deals_notes_create) | **POST** /deals/{dealId}/notes | Add a note to a deal. |
| [**deals_replace**](DealsApi.md#deals_replace) | **PUT** /deals/{dealId} | Rewrite a deal’s details. Omitted optional fields are cleared; stage is kept unless sent. |
| [**deals_update**](DealsApi.md#deals_update) | **PATCH** /deals/{dealId} | Move a deal to another stage. |


## deals_create

> Object deals_create(deals_create_request, opts)

Start tracking a brand deal.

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

api_instance = LinkyHubApi::DealsApi.new
deals_create_request = LinkyHubApi::DealsCreateRequest.new({brand_name: 'brand_name_example'}) # DealsCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Start tracking a brand deal.
  result = api_instance.deals_create(deals_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_create: #{e}"
end
```

#### Using the deals_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> deals_create_with_http_info(deals_create_request, opts)

```ruby
begin
  # Start tracking a brand deal.
  data, status_code, headers = api_instance.deals_create_with_http_info(deals_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **deals_create_request** | [**DealsCreateRequest**](DealsCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## deals_delete

> Object deals_delete(deal_id, opts)

Delete a deal. An invoice raised from it stays.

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

api_instance = LinkyHubApi::DealsApi.new
deal_id = 'deal_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Delete a deal. An invoice raised from it stays.
  result = api_instance.deals_delete(deal_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_delete: #{e}"
end
```

#### Using the deals_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> deals_delete_with_http_info(deal_id, opts)

```ruby
begin
  # Delete a deal. An invoice raised from it stays.
  data, status_code, headers = api_instance.deals_delete_with_http_info(deal_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **deal_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## deals_get

> Object deals_get(deal_id)

One brand deal with its contact, deliverables and every note.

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

api_instance = LinkyHubApi::DealsApi.new
deal_id = 'deal_id_example' # String | 

begin
  # One brand deal with its contact, deliverables and every note.
  result = api_instance.deals_get(deal_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_get: #{e}"
end
```

#### Using the deals_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> deals_get_with_http_info(deal_id)

```ruby
begin
  # One brand deal with its contact, deliverables and every note.
  data, status_code, headers = api_instance.deals_get_with_http_info(deal_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **deal_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## deals_invoice

> Object deals_invoice(deal_id, opts)

Raise a draft invoice from a deal’s brand, contact, value and deliverables. Once per deal.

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

api_instance = LinkyHubApi::DealsApi.new
deal_id = 'deal_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Raise a draft invoice from a deal’s brand, contact, value and deliverables. Once per deal.
  result = api_instance.deals_invoice(deal_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_invoice: #{e}"
end
```

#### Using the deals_invoice_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> deals_invoice_with_http_info(deal_id, opts)

```ruby
begin
  # Raise a draft invoice from a deal’s brand, contact, value and deliverables. Once per deal.
  data, status_code, headers = api_instance.deals_invoice_with_http_info(deal_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_invoice_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **deal_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## deals_list

> <PagesList200Response> deals_list

Brand deals, their stage and value.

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

api_instance = LinkyHubApi::DealsApi.new

begin
  # Brand deals, their stage and value.
  result = api_instance.deals_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_list: #{e}"
end
```

#### Using the deals_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> deals_list_with_http_info

```ruby
begin
  # Brand deals, their stage and value.
  data, status_code, headers = api_instance.deals_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_list_with_http_info: #{e}"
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


## deals_notes_create

> Object deals_notes_create(deal_id, deals_notes_create_request, opts)

Add a note to a deal.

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

api_instance = LinkyHubApi::DealsApi.new
deal_id = 'deal_id_example' # String | 
deals_notes_create_request = LinkyHubApi::DealsNotesCreateRequest.new({note: 'note_example'}) # DealsNotesCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Add a note to a deal.
  result = api_instance.deals_notes_create(deal_id, deals_notes_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_notes_create: #{e}"
end
```

#### Using the deals_notes_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> deals_notes_create_with_http_info(deal_id, deals_notes_create_request, opts)

```ruby
begin
  # Add a note to a deal.
  data, status_code, headers = api_instance.deals_notes_create_with_http_info(deal_id, deals_notes_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_notes_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **deal_id** | **String** |  |  |
| **deals_notes_create_request** | [**DealsNotesCreateRequest**](DealsNotesCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## deals_replace

> Object deals_replace(deal_id, deals_replace_request, opts)

Rewrite a deal’s details. Omitted optional fields are cleared; stage is kept unless sent.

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

api_instance = LinkyHubApi::DealsApi.new
deal_id = 'deal_id_example' # String | 
deals_replace_request = LinkyHubApi::DealsReplaceRequest.new({brand_name: 'brand_name_example'}) # DealsReplaceRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Rewrite a deal’s details. Omitted optional fields are cleared; stage is kept unless sent.
  result = api_instance.deals_replace(deal_id, deals_replace_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_replace: #{e}"
end
```

#### Using the deals_replace_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> deals_replace_with_http_info(deal_id, deals_replace_request, opts)

```ruby
begin
  # Rewrite a deal’s details. Omitted optional fields are cleared; stage is kept unless sent.
  data, status_code, headers = api_instance.deals_replace_with_http_info(deal_id, deals_replace_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_replace_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **deal_id** | **String** |  |  |
| **deals_replace_request** | [**DealsReplaceRequest**](DealsReplaceRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## deals_update

> Object deals_update(deal_id, deals_update_request, opts)

Move a deal to another stage.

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

api_instance = LinkyHubApi::DealsApi.new
deal_id = 'deal_id_example' # String | 
deals_update_request = LinkyHubApi::DealsUpdateRequest.new({stage: 'LEAD'}) # DealsUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Move a deal to another stage.
  result = api_instance.deals_update(deal_id, deals_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_update: #{e}"
end
```

#### Using the deals_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> deals_update_with_http_info(deal_id, deals_update_request, opts)

```ruby
begin
  # Move a deal to another stage.
  data, status_code, headers = api_instance.deals_update_with_http_info(deal_id, deals_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DealsApi->deals_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **deal_id** | **String** |  |  |
| **deals_update_request** | [**DealsUpdateRequest**](DealsUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

