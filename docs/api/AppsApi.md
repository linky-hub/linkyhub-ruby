# LinkyHubApi::AppsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**apps_create**](AppsApi.md#apps_create) | **POST** /apps | Register an OAuth app owned by this account. It starts in development. The response carries the client secret, once. |
| [**apps_delete**](AppsApi.md#apps_delete) | **DELETE** /apps/{appId} | Delete the app. Every token it holds stops working and every creator who connected it is disconnected. |
| [**apps_get**](AppsApi.md#apps_get) | **GET** /apps/{appId} | One of this account’s OAuth apps. |
| [**apps_list**](AppsApi.md#apps_list) | **GET** /apps | The OAuth apps this account registered, newest first, with client ids and redirect URIs. Never secrets. |
| [**apps_rotate_secret**](AppsApi.md#apps_rotate_secret) | **POST** /apps/{appId}/rotate-secret | A new client secret, returned once. The old one keeps working for 24 hours. |
| [**apps_submit**](AppsApi.md#apps_submit) | **POST** /apps/{appId}/submit | Ask Linky Hub to review the app. Once approved, any creator can connect it. |
| [**apps_update**](AppsApi.md#apps_update) | **PATCH** /apps/{appId} | Change an app’s listing and registration. Only the fields sent change; redirectUris and scopes replace the lists. |
| [**apps_webhook_delete**](AppsApi.md#apps_webhook_delete) | **DELETE** /apps/{appId}/webhook | Remove the app’s webhook. Deliveries stop. |
| [**apps_webhook_get**](AppsApi.md#apps_webhook_get) | **GET** /apps/{appId}/webhook | The app’s webhook: url, events, createdAt and lastDeliveryAt. Never the secret. 404 when none is set. |
| [**apps_webhook_rotate_secret**](AppsApi.md#apps_webhook_rotate_secret) | **POST** /apps/{appId}/webhook/rotate-secret | A new signing secret, returned once. Deliveries are signed with both secrets until previousSecretExpiresAt (24 hours). |
| [**apps_webhook_set**](AppsApi.md#apps_webhook_set) | **PUT** /apps/{appId}/webhook | Set the app’s one webhook URL and events (https on a public host). The signing secret (whsec_…) is returned only when the webhook is first created; it is null on later calls. |
| [**apps_webhook_test**](AppsApi.md#apps_webhook_test) | **POST** /apps/{appId}/webhook/test | Send one signed &#x60;ping&#x60; event to the webhook URL, about your own account. The answer describes the delivery attempt. |


## apps_create

> Object apps_create(apps_create_request, opts)

Register an OAuth app owned by this account. It starts in development. The response carries the client secret, once.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::AppsApi.new
apps_create_request = LinkyHubApi::AppsCreateRequest.new({slug: 'slug_example', name: 'name_example', homepage_url: 'homepage_url_example', redirect_uris: ['redirect_uris_example'], scopes: ['profile:read'], accept_terms: 3.56}) # AppsCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Register an OAuth app owned by this account. It starts in development. The response carries the client secret, once.
  result = api_instance.apps_create(apps_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_create: #{e}"
end
```

#### Using the apps_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> apps_create_with_http_info(apps_create_request, opts)

```ruby
begin
  # Register an OAuth app owned by this account. It starts in development. The response carries the client secret, once.
  data, status_code, headers = api_instance.apps_create_with_http_info(apps_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **apps_create_request** | [**AppsCreateRequest**](AppsCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## apps_delete

> Object apps_delete(app_id, opts)

Delete the app. Every token it holds stops working and every creator who connected it is disconnected.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::AppsApi.new
app_id = 'app_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Delete the app. Every token it holds stops working and every creator who connected it is disconnected.
  result = api_instance.apps_delete(app_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_delete: #{e}"
end
```

#### Using the apps_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> apps_delete_with_http_info(app_id, opts)

```ruby
begin
  # Delete the app. Every token it holds stops working and every creator who connected it is disconnected.
  data, status_code, headers = api_instance.apps_delete_with_http_info(app_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## apps_get

> Object apps_get(app_id)

One of this account’s OAuth apps.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::AppsApi.new
app_id = 'app_id_example' # String | 

begin
  # One of this account’s OAuth apps.
  result = api_instance.apps_get(app_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_get: #{e}"
end
```

#### Using the apps_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> apps_get_with_http_info(app_id)

```ruby
begin
  # One of this account’s OAuth apps.
  data, status_code, headers = api_instance.apps_get_with_http_info(app_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## apps_list

> <PagesList200Response> apps_list

The OAuth apps this account registered, newest first, with client ids and redirect URIs. Never secrets.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::AppsApi.new

begin
  # The OAuth apps this account registered, newest first, with client ids and redirect URIs. Never secrets.
  result = api_instance.apps_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_list: #{e}"
end
```

#### Using the apps_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> apps_list_with_http_info

```ruby
begin
  # The OAuth apps this account registered, newest first, with client ids and redirect URIs. Never secrets.
  data, status_code, headers = api_instance.apps_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_list_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## apps_rotate_secret

> Object apps_rotate_secret(app_id, opts)

A new client secret, returned once. The old one keeps working for 24 hours.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::AppsApi.new
app_id = 'app_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # A new client secret, returned once. The old one keeps working for 24 hours.
  result = api_instance.apps_rotate_secret(app_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_rotate_secret: #{e}"
end
```

#### Using the apps_rotate_secret_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> apps_rotate_secret_with_http_info(app_id, opts)

```ruby
begin
  # A new client secret, returned once. The old one keeps working for 24 hours.
  data, status_code, headers = api_instance.apps_rotate_secret_with_http_info(app_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_rotate_secret_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## apps_submit

> Object apps_submit(app_id, opts)

Ask Linky Hub to review the app. Once approved, any creator can connect it.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::AppsApi.new
app_id = 'app_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Ask Linky Hub to review the app. Once approved, any creator can connect it.
  result = api_instance.apps_submit(app_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_submit: #{e}"
end
```

#### Using the apps_submit_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> apps_submit_with_http_info(app_id, opts)

```ruby
begin
  # Ask Linky Hub to review the app. Once approved, any creator can connect it.
  data, status_code, headers = api_instance.apps_submit_with_http_info(app_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_submit_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## apps_update

> Object apps_update(app_id, apps_update_request, opts)

Change an app’s listing and registration. Only the fields sent change; redirectUris and scopes replace the lists.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::AppsApi.new
app_id = 'app_id_example' # String | 
apps_update_request = LinkyHubApi::AppsUpdateRequest.new # AppsUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Change an app’s listing and registration. Only the fields sent change; redirectUris and scopes replace the lists.
  result = api_instance.apps_update(app_id, apps_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_update: #{e}"
end
```

#### Using the apps_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> apps_update_with_http_info(app_id, apps_update_request, opts)

```ruby
begin
  # Change an app’s listing and registration. Only the fields sent change; redirectUris and scopes replace the lists.
  data, status_code, headers = api_instance.apps_update_with_http_info(app_id, apps_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |
| **apps_update_request** | [**AppsUpdateRequest**](AppsUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## apps_webhook_delete

> Object apps_webhook_delete(app_id, opts)

Remove the app’s webhook. Deliveries stop.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::AppsApi.new
app_id = 'app_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Remove the app’s webhook. Deliveries stop.
  result = api_instance.apps_webhook_delete(app_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_webhook_delete: #{e}"
end
```

#### Using the apps_webhook_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> apps_webhook_delete_with_http_info(app_id, opts)

```ruby
begin
  # Remove the app’s webhook. Deliveries stop.
  data, status_code, headers = api_instance.apps_webhook_delete_with_http_info(app_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_webhook_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## apps_webhook_get

> Object apps_webhook_get(app_id)

The app’s webhook: url, events, createdAt and lastDeliveryAt. Never the secret. 404 when none is set.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::AppsApi.new
app_id = 'app_id_example' # String | 

begin
  # The app’s webhook: url, events, createdAt and lastDeliveryAt. Never the secret. 404 when none is set.
  result = api_instance.apps_webhook_get(app_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_webhook_get: #{e}"
end
```

#### Using the apps_webhook_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> apps_webhook_get_with_http_info(app_id)

```ruby
begin
  # The app’s webhook: url, events, createdAt and lastDeliveryAt. Never the secret. 404 when none is set.
  data, status_code, headers = api_instance.apps_webhook_get_with_http_info(app_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_webhook_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## apps_webhook_rotate_secret

> Object apps_webhook_rotate_secret(app_id, opts)

A new signing secret, returned once. Deliveries are signed with both secrets until previousSecretExpiresAt (24 hours).

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::AppsApi.new
app_id = 'app_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # A new signing secret, returned once. Deliveries are signed with both secrets until previousSecretExpiresAt (24 hours).
  result = api_instance.apps_webhook_rotate_secret(app_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_webhook_rotate_secret: #{e}"
end
```

#### Using the apps_webhook_rotate_secret_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> apps_webhook_rotate_secret_with_http_info(app_id, opts)

```ruby
begin
  # A new signing secret, returned once. Deliveries are signed with both secrets until previousSecretExpiresAt (24 hours).
  data, status_code, headers = api_instance.apps_webhook_rotate_secret_with_http_info(app_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_webhook_rotate_secret_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## apps_webhook_set

> Object apps_webhook_set(app_id, apps_webhook_set_request, opts)

Set the app’s one webhook URL and events (https on a public host). The signing secret (whsec_…) is returned only when the webhook is first created; it is null on later calls.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::AppsApi.new
app_id = 'app_id_example' # String | 
apps_webhook_set_request = LinkyHubApi::AppsWebhookSetRequest.new({url: 'url_example', events: ['order.paid']}) # AppsWebhookSetRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Set the app’s one webhook URL and events (https on a public host). The signing secret (whsec_…) is returned only when the webhook is first created; it is null on later calls.
  result = api_instance.apps_webhook_set(app_id, apps_webhook_set_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_webhook_set: #{e}"
end
```

#### Using the apps_webhook_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> apps_webhook_set_with_http_info(app_id, apps_webhook_set_request, opts)

```ruby
begin
  # Set the app’s one webhook URL and events (https on a public host). The signing secret (whsec_…) is returned only when the webhook is first created; it is null on later calls.
  data, status_code, headers = api_instance.apps_webhook_set_with_http_info(app_id, apps_webhook_set_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_webhook_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |
| **apps_webhook_set_request** | [**AppsWebhookSetRequest**](AppsWebhookSetRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## apps_webhook_test

> Object apps_webhook_test(app_id, opts)

Send one signed `ping` event to the webhook URL, about your own account. The answer describes the delivery attempt.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = LinkyHubApi::AppsApi.new
app_id = 'app_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Send one signed `ping` event to the webhook URL, about your own account. The answer describes the delivery attempt.
  result = api_instance.apps_webhook_test(app_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_webhook_test: #{e}"
end
```

#### Using the apps_webhook_test_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> apps_webhook_test_with_http_info(app_id, opts)

```ruby
begin
  # Send one signed `ping` event to the webhook URL, about your own account. The answer describes the delivery attempt.
  data, status_code, headers = api_instance.apps_webhook_test_with_http_info(app_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AppsApi->apps_webhook_test_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **app_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

