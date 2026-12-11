# LinkyHubApi::IntegrationsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**integrations_delete**](IntegrationsApi.md#integrations_delete) | **DELETE** /integrations/{provider} | Disconnect a newsletter integration. |
| [**integrations_list**](IntegrationsApi.md#integrations_list) | **GET** /integrations | Newsletter tools new subscribers are copied to, with their last sync. Never the credentials. |
| [**integrations_set**](IntegrationsApi.md#integrations_set) | **PUT** /integrations/{provider} | Connect or replace a newsletter integration (paid plans). Webhooks must be https on a public host. |


## integrations_delete

> Object integrations_delete(provider, opts)

Disconnect a newsletter integration.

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

api_instance = LinkyHubApi::IntegrationsApi.new
provider = 'MAILCHIMP' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Disconnect a newsletter integration.
  result = api_instance.integrations_delete(provider, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling IntegrationsApi->integrations_delete: #{e}"
end
```

#### Using the integrations_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> integrations_delete_with_http_info(provider, opts)

```ruby
begin
  # Disconnect a newsletter integration.
  data, status_code, headers = api_instance.integrations_delete_with_http_info(provider, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling IntegrationsApi->integrations_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **provider** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## integrations_list

> <PagesList200Response> integrations_list

Newsletter tools new subscribers are copied to, with their last sync. Never the credentials.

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

api_instance = LinkyHubApi::IntegrationsApi.new

begin
  # Newsletter tools new subscribers are copied to, with their last sync. Never the credentials.
  result = api_instance.integrations_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling IntegrationsApi->integrations_list: #{e}"
end
```

#### Using the integrations_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> integrations_list_with_http_info

```ruby
begin
  # Newsletter tools new subscribers are copied to, with their last sync. Never the credentials.
  data, status_code, headers = api_instance.integrations_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling IntegrationsApi->integrations_list_with_http_info: #{e}"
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


## integrations_set

> Object integrations_set(provider, integrations_set_request, opts)

Connect or replace a newsletter integration (paid plans). Webhooks must be https on a public host.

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

api_instance = LinkyHubApi::IntegrationsApi.new
provider = 'MAILCHIMP' # String | 
integrations_set_request = LinkyHubApi::IntegrationsSetRequest.new({credentials: LinkyHubApi::IntegrationsSetRequestCredentials.new}) # IntegrationsSetRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Connect or replace a newsletter integration (paid plans). Webhooks must be https on a public host.
  result = api_instance.integrations_set(provider, integrations_set_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling IntegrationsApi->integrations_set: #{e}"
end
```

#### Using the integrations_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> integrations_set_with_http_info(provider, integrations_set_request, opts)

```ruby
begin
  # Connect or replace a newsletter integration (paid plans). Webhooks must be https on a public host.
  data, status_code, headers = api_instance.integrations_set_with_http_info(provider, integrations_set_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling IntegrationsApi->integrations_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **provider** | **String** |  |  |
| **integrations_set_request** | [**IntegrationsSetRequest**](IntegrationsSetRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

