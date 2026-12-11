# LinkyHubApi::InvoicesApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**invoices_create**](InvoicesApi.md#invoices_create) | **POST** /invoices | Create a one-line draft invoice. |
| [**invoices_delete**](InvoicesApi.md#invoices_delete) | **DELETE** /invoices/{invoiceId} | Delete a draft invoice. Anything sent is voided instead, so numbering stays continuous. |
| [**invoices_get**](InvoicesApi.md#invoices_get) | **GET** /invoices/{invoiceId} | One invoice in full: client, lines, tax, totals and dates. |
| [**invoices_list**](InvoicesApi.md#invoices_list) | **GET** /invoices | Invoices sent, and whether they were paid. |
| [**invoices_replace**](InvoicesApi.md#invoices_replace) | **PUT** /invoices/{invoiceId} | Rewrite a draft or sent invoice: client, lines, tax, notes, due date. Paid and void ones are fixed. |
| [**invoices_send**](InvoicesApi.md#invoices_send) | **POST** /invoices/{invoiceId}/send | Mark an invoice sent and email the client its link. |
| [**invoices_update**](InvoicesApi.md#invoices_update) | **PATCH** /invoices/{invoiceId} | Mark an invoice paid or void. |


## invoices_create

> Object invoices_create(invoices_create_request, opts)

Create a one-line draft invoice.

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

api_instance = LinkyHubApi::InvoicesApi.new
invoices_create_request = LinkyHubApi::InvoicesCreateRequest.new({client_name: 'client_name_example', client_email: 'client_email_example', description: 'description_example', amount_cents: 37}) # InvoicesCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Create a one-line draft invoice.
  result = api_instance.invoices_create(invoices_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_create: #{e}"
end
```

#### Using the invoices_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> invoices_create_with_http_info(invoices_create_request, opts)

```ruby
begin
  # Create a one-line draft invoice.
  data, status_code, headers = api_instance.invoices_create_with_http_info(invoices_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **invoices_create_request** | [**InvoicesCreateRequest**](InvoicesCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## invoices_delete

> Object invoices_delete(invoice_id, opts)

Delete a draft invoice. Anything sent is voided instead, so numbering stays continuous.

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

api_instance = LinkyHubApi::InvoicesApi.new
invoice_id = 'invoice_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Delete a draft invoice. Anything sent is voided instead, so numbering stays continuous.
  result = api_instance.invoices_delete(invoice_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_delete: #{e}"
end
```

#### Using the invoices_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> invoices_delete_with_http_info(invoice_id, opts)

```ruby
begin
  # Delete a draft invoice. Anything sent is voided instead, so numbering stays continuous.
  data, status_code, headers = api_instance.invoices_delete_with_http_info(invoice_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **invoice_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## invoices_get

> Object invoices_get(invoice_id)

One invoice in full: client, lines, tax, totals and dates.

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

api_instance = LinkyHubApi::InvoicesApi.new
invoice_id = 'invoice_id_example' # String | 

begin
  # One invoice in full: client, lines, tax, totals and dates.
  result = api_instance.invoices_get(invoice_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_get: #{e}"
end
```

#### Using the invoices_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> invoices_get_with_http_info(invoice_id)

```ruby
begin
  # One invoice in full: client, lines, tax, totals and dates.
  data, status_code, headers = api_instance.invoices_get_with_http_info(invoice_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **invoice_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## invoices_list

> <PagesList200Response> invoices_list

Invoices sent, and whether they were paid.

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

api_instance = LinkyHubApi::InvoicesApi.new

begin
  # Invoices sent, and whether they were paid.
  result = api_instance.invoices_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_list: #{e}"
end
```

#### Using the invoices_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> invoices_list_with_http_info

```ruby
begin
  # Invoices sent, and whether they were paid.
  data, status_code, headers = api_instance.invoices_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_list_with_http_info: #{e}"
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


## invoices_replace

> Object invoices_replace(invoice_id, invoices_replace_request, opts)

Rewrite a draft or sent invoice: client, lines, tax, notes, due date. Paid and void ones are fixed.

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

api_instance = LinkyHubApi::InvoicesApi.new
invoice_id = 'invoice_id_example' # String | 
invoices_replace_request = LinkyHubApi::InvoicesReplaceRequest.new({client_name: 'client_name_example', client_email: 'client_email_example', line_items: [LinkyHubApi::InvoicesReplaceRequestLineItemsInner.new({description: 'description_example', quantity: 3.56, unit_price_cents: 37})]}) # InvoicesReplaceRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Rewrite a draft or sent invoice: client, lines, tax, notes, due date. Paid and void ones are fixed.
  result = api_instance.invoices_replace(invoice_id, invoices_replace_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_replace: #{e}"
end
```

#### Using the invoices_replace_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> invoices_replace_with_http_info(invoice_id, invoices_replace_request, opts)

```ruby
begin
  # Rewrite a draft or sent invoice: client, lines, tax, notes, due date. Paid and void ones are fixed.
  data, status_code, headers = api_instance.invoices_replace_with_http_info(invoice_id, invoices_replace_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_replace_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **invoice_id** | **String** |  |  |
| **invoices_replace_request** | [**InvoicesReplaceRequest**](InvoicesReplaceRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## invoices_send

> Object invoices_send(invoice_id, opts)

Mark an invoice sent and email the client its link.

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

api_instance = LinkyHubApi::InvoicesApi.new
invoice_id = 'invoice_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Mark an invoice sent and email the client its link.
  result = api_instance.invoices_send(invoice_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_send: #{e}"
end
```

#### Using the invoices_send_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> invoices_send_with_http_info(invoice_id, opts)

```ruby
begin
  # Mark an invoice sent and email the client its link.
  data, status_code, headers = api_instance.invoices_send_with_http_info(invoice_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_send_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **invoice_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## invoices_update

> Object invoices_update(invoice_id, invoices_update_request, opts)

Mark an invoice paid or void.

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

api_instance = LinkyHubApi::InvoicesApi.new
invoice_id = 'invoice_id_example' # String | 
invoices_update_request = LinkyHubApi::InvoicesUpdateRequest.new({status: 'PAID'}) # InvoicesUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Mark an invoice paid or void.
  result = api_instance.invoices_update(invoice_id, invoices_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_update: #{e}"
end
```

#### Using the invoices_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> invoices_update_with_http_info(invoice_id, invoices_update_request, opts)

```ruby
begin
  # Mark an invoice paid or void.
  data, status_code, headers = api_instance.invoices_update_with_http_info(invoice_id, invoices_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling InvoicesApi->invoices_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **invoice_id** | **String** |  |  |
| **invoices_update_request** | [**InvoicesUpdateRequest**](InvoicesUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

