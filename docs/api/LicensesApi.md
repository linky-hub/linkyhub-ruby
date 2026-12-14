# LinkyHubApi::LicensesApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**licenses_list**](LicensesApi.md#licenses_list) | **GET** /licenses | License keys issued for orders, newest first (100 at most). Filter by orderId. |
| [**licenses_revoke**](LicensesApi.md#licenses_revoke) | **POST** /licenses/{licenseId}/revoke | Revoke a license key: checks through /api/licenses then answer revoked. |


## licenses_list

> <PagesList200Response> licenses_list(opts)

License keys issued for orders, newest first (100 at most). Filter by orderId.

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

api_instance = LinkyHubApi::LicensesApi.new
opts = {
  order_id: 'order_id_example' # String | 
}

begin
  # License keys issued for orders, newest first (100 at most). Filter by orderId.
  result = api_instance.licenses_list(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LicensesApi->licenses_list: #{e}"
end
```

#### Using the licenses_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> licenses_list_with_http_info(opts)

```ruby
begin
  # License keys issued for orders, newest first (100 at most). Filter by orderId.
  data, status_code, headers = api_instance.licenses_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LicensesApi->licenses_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **order_id** | **String** |  | [optional] |

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## licenses_revoke

> Object licenses_revoke(license_id, opts)

Revoke a license key: checks through /api/licenses then answer revoked.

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

api_instance = LinkyHubApi::LicensesApi.new
license_id = 'license_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Revoke a license key: checks through /api/licenses then answer revoked.
  result = api_instance.licenses_revoke(license_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LicensesApi->licenses_revoke: #{e}"
end
```

#### Using the licenses_revoke_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> licenses_revoke_with_http_info(license_id, opts)

```ruby
begin
  # Revoke a license key: checks through /api/licenses then answer revoked.
  data, status_code, headers = api_instance.licenses_revoke_with_http_info(license_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LicensesApi->licenses_revoke_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **license_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

