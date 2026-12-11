# LinkyHubApi::AffiliatesApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**affiliates_list**](AffiliatesApi.md#affiliates_list) | **GET** /affiliates | People promoting the creator, their sales and what they are owed. |
| [**affiliates_mark_paid**](AffiliatesApi.md#affiliates_mark_paid) | **POST** /affiliates/{affiliateId}/mark-paid | Record that what an affiliate is owed has been paid. A bookkeeping mark; no money moves. |
| [**affiliates_program_get**](AffiliatesApi.md#affiliates_program_get) | **GET** /affiliates/program | The creator’s affiliate programme terms, or null if they have never run one. |
| [**affiliates_program_set**](AffiliatesApi.md#affiliates_program_set) | **PUT** /affiliates/program | Start, change or pause the affiliate programme. Past sales keep the rate they earned at. |
| [**affiliates_update**](AffiliatesApi.md#affiliates_update) | **PATCH** /affiliates/{affiliateId} | Approve, reject or suspend an affiliate. |


## affiliates_list

> <PagesList200Response> affiliates_list

People promoting the creator, their sales and what they are owed.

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

api_instance = LinkyHubApi::AffiliatesApi.new

begin
  # People promoting the creator, their sales and what they are owed.
  result = api_instance.affiliates_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AffiliatesApi->affiliates_list: #{e}"
end
```

#### Using the affiliates_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> affiliates_list_with_http_info

```ruby
begin
  # People promoting the creator, their sales and what they are owed.
  data, status_code, headers = api_instance.affiliates_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AffiliatesApi->affiliates_list_with_http_info: #{e}"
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


## affiliates_mark_paid

> Object affiliates_mark_paid(affiliate_id, opts)

Record that what an affiliate is owed has been paid. A bookkeeping mark; no money moves.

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

api_instance = LinkyHubApi::AffiliatesApi.new
affiliate_id = 'affiliate_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Record that what an affiliate is owed has been paid. A bookkeeping mark; no money moves.
  result = api_instance.affiliates_mark_paid(affiliate_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AffiliatesApi->affiliates_mark_paid: #{e}"
end
```

#### Using the affiliates_mark_paid_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> affiliates_mark_paid_with_http_info(affiliate_id, opts)

```ruby
begin
  # Record that what an affiliate is owed has been paid. A bookkeeping mark; no money moves.
  data, status_code, headers = api_instance.affiliates_mark_paid_with_http_info(affiliate_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AffiliatesApi->affiliates_mark_paid_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **affiliate_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## affiliates_program_get

> Object affiliates_program_get

The creator’s affiliate programme terms, or null if they have never run one.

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

api_instance = LinkyHubApi::AffiliatesApi.new

begin
  # The creator’s affiliate programme terms, or null if they have never run one.
  result = api_instance.affiliates_program_get
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AffiliatesApi->affiliates_program_get: #{e}"
end
```

#### Using the affiliates_program_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> affiliates_program_get_with_http_info

```ruby
begin
  # The creator’s affiliate programme terms, or null if they have never run one.
  data, status_code, headers = api_instance.affiliates_program_get_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AffiliatesApi->affiliates_program_get_with_http_info: #{e}"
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


## affiliates_program_set

> Object affiliates_program_set(affiliates_program_set_request, opts)

Start, change or pause the affiliate programme. Past sales keep the rate they earned at.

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

api_instance = LinkyHubApi::AffiliatesApi.new
affiliates_program_set_request = LinkyHubApi::AffiliatesProgramSetRequest.new({commission_percent: 37, cookie_days: 37, requires_approval: false, is_active: false}) # AffiliatesProgramSetRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Start, change or pause the affiliate programme. Past sales keep the rate they earned at.
  result = api_instance.affiliates_program_set(affiliates_program_set_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AffiliatesApi->affiliates_program_set: #{e}"
end
```

#### Using the affiliates_program_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> affiliates_program_set_with_http_info(affiliates_program_set_request, opts)

```ruby
begin
  # Start, change or pause the affiliate programme. Past sales keep the rate they earned at.
  data, status_code, headers = api_instance.affiliates_program_set_with_http_info(affiliates_program_set_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AffiliatesApi->affiliates_program_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **affiliates_program_set_request** | [**AffiliatesProgramSetRequest**](AffiliatesProgramSetRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## affiliates_update

> Object affiliates_update(affiliate_id, affiliates_update_request, opts)

Approve, reject or suspend an affiliate.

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

api_instance = LinkyHubApi::AffiliatesApi.new
affiliate_id = 'affiliate_id_example' # String | 
affiliates_update_request = LinkyHubApi::AffiliatesUpdateRequest.new({status: 'APPROVED'}) # AffiliatesUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Approve, reject or suspend an affiliate.
  result = api_instance.affiliates_update(affiliate_id, affiliates_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AffiliatesApi->affiliates_update: #{e}"
end
```

#### Using the affiliates_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> affiliates_update_with_http_info(affiliate_id, affiliates_update_request, opts)

```ruby
begin
  # Approve, reject or suspend an affiliate.
  data, status_code, headers = api_instance.affiliates_update_with_http_info(affiliate_id, affiliates_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AffiliatesApi->affiliates_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **affiliate_id** | **String** |  |  |
| **affiliates_update_request** | [**AffiliatesUpdateRequest**](AffiliatesUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

