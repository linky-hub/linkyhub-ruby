# LinkyHubApi::MailApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**mail_connect**](MailApi.md#mail_connect) | **POST** /mail/connections | Connect the creator’s own email or SMS provider (paid plans). Credentials go to the provider gateway and are never stored by Linky Hub. |
| [**mail_disconnect**](MailApi.md#mail_disconnect) | **DELETE** /mail/connections/{channel} | Disconnect the email or SMS provider. |
| [**mail_domain_delete**](MailApi.md#mail_domain_delete) | **DELETE** /mail/sending-domain | Stop sending from your own domain. |
| [**mail_domain_set**](MailApi.md#mail_domain_set) | **PUT** /mail/sending-domain | Send from your own address. Returns the DNS records to add; then call mail.domain.verify. |
| [**mail_domain_verify**](MailApi.md#mail_domain_verify) | **POST** /mail/sending-domain/verify | Check the sending domain’s DNS records now. |
| [**mail_get**](MailApi.md#mail_get) | **GET** /mail | The connected email and SMS providers, their health, the sending domain and its DNS records, and the postal address. |
| [**mail_postal_address_set**](MailApi.md#mail_postal_address_set) | **PUT** /mail/postal-address | The postal address printed in every email footer, as anti-spam law requires. |
| [**mail_providers**](MailApi.md#mail_providers) | **GET** /mail/providers | Provider kinds that can be connected, per channel, with the credential fields each needs. |
| [**mail_resume**](MailApi.md#mail_resume) | **POST** /mail/resume | Resume sending after a pause for bounce or complaint rates, once the cause is fixed. |


## mail_connect

> Object mail_connect(mail_connect_request, opts)

Connect the creator’s own email or SMS provider (paid plans). Credentials go to the provider gateway and are never stored by Linky Hub.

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

api_instance = LinkyHubApi::MailApi.new
mail_connect_request = LinkyHubApi::MailConnectRequest.new({channel: 'email', kind: 'kind_example', values: { key: 'inner_example'}}) # MailConnectRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Connect the creator’s own email or SMS provider (paid plans). Credentials go to the provider gateway and are never stored by Linky Hub.
  result = api_instance.mail_connect(mail_connect_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_connect: #{e}"
end
```

#### Using the mail_connect_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> mail_connect_with_http_info(mail_connect_request, opts)

```ruby
begin
  # Connect the creator’s own email or SMS provider (paid plans). Credentials go to the provider gateway and are never stored by Linky Hub.
  data, status_code, headers = api_instance.mail_connect_with_http_info(mail_connect_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_connect_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **mail_connect_request** | [**MailConnectRequest**](MailConnectRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## mail_disconnect

> Object mail_disconnect(channel, opts)

Disconnect the email or SMS provider.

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

api_instance = LinkyHubApi::MailApi.new
channel = 'email' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Disconnect the email or SMS provider.
  result = api_instance.mail_disconnect(channel, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_disconnect: #{e}"
end
```

#### Using the mail_disconnect_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> mail_disconnect_with_http_info(channel, opts)

```ruby
begin
  # Disconnect the email or SMS provider.
  data, status_code, headers = api_instance.mail_disconnect_with_http_info(channel, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_disconnect_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **channel** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## mail_domain_delete

> Object mail_domain_delete(opts)

Stop sending from your own domain.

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

api_instance = LinkyHubApi::MailApi.new
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Stop sending from your own domain.
  result = api_instance.mail_domain_delete(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_domain_delete: #{e}"
end
```

#### Using the mail_domain_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> mail_domain_delete_with_http_info(opts)

```ruby
begin
  # Stop sending from your own domain.
  data, status_code, headers = api_instance.mail_domain_delete_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_domain_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## mail_domain_set

> Object mail_domain_set(mail_domain_set_request, opts)

Send from your own address. Returns the DNS records to add; then call mail.domain.verify.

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

api_instance = LinkyHubApi::MailApi.new
mail_domain_set_request = LinkyHubApi::MailDomainSetRequest.new({from_address: 'from_address_example'}) # MailDomainSetRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Send from your own address. Returns the DNS records to add; then call mail.domain.verify.
  result = api_instance.mail_domain_set(mail_domain_set_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_domain_set: #{e}"
end
```

#### Using the mail_domain_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> mail_domain_set_with_http_info(mail_domain_set_request, opts)

```ruby
begin
  # Send from your own address. Returns the DNS records to add; then call mail.domain.verify.
  data, status_code, headers = api_instance.mail_domain_set_with_http_info(mail_domain_set_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_domain_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **mail_domain_set_request** | [**MailDomainSetRequest**](MailDomainSetRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## mail_domain_verify

> Object mail_domain_verify(opts)

Check the sending domain’s DNS records now.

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

api_instance = LinkyHubApi::MailApi.new
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Check the sending domain’s DNS records now.
  result = api_instance.mail_domain_verify(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_domain_verify: #{e}"
end
```

#### Using the mail_domain_verify_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> mail_domain_verify_with_http_info(opts)

```ruby
begin
  # Check the sending domain’s DNS records now.
  data, status_code, headers = api_instance.mail_domain_verify_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_domain_verify_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## mail_get

> Object mail_get

The connected email and SMS providers, their health, the sending domain and its DNS records, and the postal address.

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

api_instance = LinkyHubApi::MailApi.new

begin
  # The connected email and SMS providers, their health, the sending domain and its DNS records, and the postal address.
  result = api_instance.mail_get
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_get: #{e}"
end
```

#### Using the mail_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> mail_get_with_http_info

```ruby
begin
  # The connected email and SMS providers, their health, the sending domain and its DNS records, and the postal address.
  data, status_code, headers = api_instance.mail_get_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_get_with_http_info: #{e}"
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


## mail_postal_address_set

> Object mail_postal_address_set(mail_postal_address_set_request, opts)

The postal address printed in every email footer, as anti-spam law requires.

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

api_instance = LinkyHubApi::MailApi.new
mail_postal_address_set_request = LinkyHubApi::MailPostalAddressSetRequest.new({postal_address: 'postal_address_example'}) # MailPostalAddressSetRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # The postal address printed in every email footer, as anti-spam law requires.
  result = api_instance.mail_postal_address_set(mail_postal_address_set_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_postal_address_set: #{e}"
end
```

#### Using the mail_postal_address_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> mail_postal_address_set_with_http_info(mail_postal_address_set_request, opts)

```ruby
begin
  # The postal address printed in every email footer, as anti-spam law requires.
  data, status_code, headers = api_instance.mail_postal_address_set_with_http_info(mail_postal_address_set_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_postal_address_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **mail_postal_address_set_request** | [**MailPostalAddressSetRequest**](MailPostalAddressSetRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## mail_providers

> Object mail_providers

Provider kinds that can be connected, per channel, with the credential fields each needs.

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

api_instance = LinkyHubApi::MailApi.new

begin
  # Provider kinds that can be connected, per channel, with the credential fields each needs.
  result = api_instance.mail_providers
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_providers: #{e}"
end
```

#### Using the mail_providers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> mail_providers_with_http_info

```ruby
begin
  # Provider kinds that can be connected, per channel, with the credential fields each needs.
  data, status_code, headers = api_instance.mail_providers_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_providers_with_http_info: #{e}"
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


## mail_resume

> Object mail_resume(opts)

Resume sending after a pause for bounce or complaint rates, once the cause is fixed.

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

api_instance = LinkyHubApi::MailApi.new
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Resume sending after a pause for bounce or complaint rates, once the cause is fixed.
  result = api_instance.mail_resume(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_resume: #{e}"
end
```

#### Using the mail_resume_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> mail_resume_with_http_info(opts)

```ruby
begin
  # Resume sending after a pause for bounce or complaint rates, once the cause is fixed.
  data, status_code, headers = api_instance.mail_resume_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling MailApi->mail_resume_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

