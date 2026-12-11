# LinkyHubApi::DomainsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**domains_create**](DomainsApi.md#domains_create) | **POST** /domains | Connect a custom domain (Pro). Returns the TXT token to publish, and &#x60;connectUrl&#x60; when the domain’s DNS host supports Domain Connect (one click adds both records; else null); then call domains.verify. |
| [**domains_delete**](DomainsApi.md#domains_delete) | **DELETE** /domains/{domainId} | Disconnect a custom domain. The page stays at its Linky Hub address. |
| [**domains_list**](DomainsApi.md#domains_list) | **GET** /domains | Custom domains, their status, and the DNS records each one needs. |
| [**domains_verify**](DomainsApi.md#domains_verify) | **POST** /domains/{domainId}/verify | Check the domain’s TXT and CNAME records and advance its status. |


## domains_create

> Object domains_create(domains_create_request, opts)

Connect a custom domain (Pro). Returns the TXT token to publish, and `connectUrl` when the domain’s DNS host supports Domain Connect (one click adds both records; else null); then call domains.verify.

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

api_instance = LinkyHubApi::DomainsApi.new
domains_create_request = LinkyHubApi::DomainsCreateRequest.new({hostname: 'hostname_example'}) # DomainsCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Connect a custom domain (Pro). Returns the TXT token to publish, and `connectUrl` when the domain’s DNS host supports Domain Connect (one click adds both records; else null); then call domains.verify.
  result = api_instance.domains_create(domains_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DomainsApi->domains_create: #{e}"
end
```

#### Using the domains_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> domains_create_with_http_info(domains_create_request, opts)

```ruby
begin
  # Connect a custom domain (Pro). Returns the TXT token to publish, and `connectUrl` when the domain’s DNS host supports Domain Connect (one click adds both records; else null); then call domains.verify.
  data, status_code, headers = api_instance.domains_create_with_http_info(domains_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DomainsApi->domains_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domains_create_request** | [**DomainsCreateRequest**](DomainsCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## domains_delete

> Object domains_delete(domain_id, opts)

Disconnect a custom domain. The page stays at its Linky Hub address.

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

api_instance = LinkyHubApi::DomainsApi.new
domain_id = 'domain_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Disconnect a custom domain. The page stays at its Linky Hub address.
  result = api_instance.domains_delete(domain_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DomainsApi->domains_delete: #{e}"
end
```

#### Using the domains_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> domains_delete_with_http_info(domain_id, opts)

```ruby
begin
  # Disconnect a custom domain. The page stays at its Linky Hub address.
  data, status_code, headers = api_instance.domains_delete_with_http_info(domain_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DomainsApi->domains_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## domains_list

> <PagesList200Response> domains_list

Custom domains, their status, and the DNS records each one needs.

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

api_instance = LinkyHubApi::DomainsApi.new

begin
  # Custom domains, their status, and the DNS records each one needs.
  result = api_instance.domains_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DomainsApi->domains_list: #{e}"
end
```

#### Using the domains_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> domains_list_with_http_info

```ruby
begin
  # Custom domains, their status, and the DNS records each one needs.
  data, status_code, headers = api_instance.domains_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DomainsApi->domains_list_with_http_info: #{e}"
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


## domains_verify

> Object domains_verify(domain_id, opts)

Check the domain’s TXT and CNAME records and advance its status.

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

api_instance = LinkyHubApi::DomainsApi.new
domain_id = 'domain_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Check the domain’s TXT and CNAME records and advance its status.
  result = api_instance.domains_verify(domain_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DomainsApi->domains_verify: #{e}"
end
```

#### Using the domains_verify_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> domains_verify_with_http_info(domain_id, opts)

```ruby
begin
  # Check the domain’s TXT and CNAME records and advance its status.
  data, status_code, headers = api_instance.domains_verify_with_http_info(domain_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling DomainsApi->domains_verify_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **domain_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

