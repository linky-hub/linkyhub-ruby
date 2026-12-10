# LinkyHubApi::TextsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**texts_create**](TextsApi.md#texts_create) | **POST** /texts | Draft a text broadcast to the text list. |
| [**texts_delete**](TextsApi.md#texts_delete) | **DELETE** /texts/{textId} | Delete a text broadcast that has not been sent. Sent ones stay as a record. |
| [**texts_list**](TextsApi.md#texts_list) | **GET** /texts | Text broadcasts, newest first (up to 50), with segments and delivery counts. |
| [**texts_measure**](TextsApi.md#texts_measure) | **POST** /texts/measure | How many SMS segments a message takes, before anything is saved. |
| [**texts_send**](TextsApi.md#texts_send) | **POST** /texts/{textId}/send | Send a drafted text broadcast through Hermetica. |
| [**texts_subscribers_create**](TextsApi.md#texts_subscribers_create) | **POST** /texts/subscribers | Add a phone number to the text list, recording the consent wording the person agreed to. |
| [**texts_subscribers_list**](TextsApi.md#texts_subscribers_list) | **GET** /texts/subscribers | The text list, newest first (up to 500), with when and how each person consented. |
| [**texts_subscribers_opt_out**](TextsApi.md#texts_subscribers_opt_out) | **POST** /texts/subscribers/opt-out | Stop texting a number. Idempotent; the consent record is kept. |


## texts_create

> Object texts_create(texts_create_request)

Draft a text broadcast to the text list.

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

api_instance = LinkyHubApi::TextsApi.new
texts_create_request = LinkyHubApi::TextsCreateRequest.new({body: 'body_example'}) # TextsCreateRequest | 

begin
  # Draft a text broadcast to the text list.
  result = api_instance.texts_create(texts_create_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_create: #{e}"
end
```

#### Using the texts_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> texts_create_with_http_info(texts_create_request)

```ruby
begin
  # Draft a text broadcast to the text list.
  data, status_code, headers = api_instance.texts_create_with_http_info(texts_create_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **texts_create_request** | [**TextsCreateRequest**](TextsCreateRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## texts_delete

> Object texts_delete(text_id)

Delete a text broadcast that has not been sent. Sent ones stay as a record.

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

api_instance = LinkyHubApi::TextsApi.new
text_id = 'text_id_example' # String | 

begin
  # Delete a text broadcast that has not been sent. Sent ones stay as a record.
  result = api_instance.texts_delete(text_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_delete: #{e}"
end
```

#### Using the texts_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> texts_delete_with_http_info(text_id)

```ruby
begin
  # Delete a text broadcast that has not been sent. Sent ones stay as a record.
  data, status_code, headers = api_instance.texts_delete_with_http_info(text_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **text_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## texts_list

> <PagesList200Response> texts_list

Text broadcasts, newest first (up to 50), with segments and delivery counts.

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

api_instance = LinkyHubApi::TextsApi.new

begin
  # Text broadcasts, newest first (up to 50), with segments and delivery counts.
  result = api_instance.texts_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_list: #{e}"
end
```

#### Using the texts_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> texts_list_with_http_info

```ruby
begin
  # Text broadcasts, newest first (up to 50), with segments and delivery counts.
  data, status_code, headers = api_instance.texts_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_list_with_http_info: #{e}"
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


## texts_measure

> Object texts_measure(texts_measure_request)

How many SMS segments a message takes, before anything is saved.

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

api_instance = LinkyHubApi::TextsApi.new
texts_measure_request = LinkyHubApi::TextsMeasureRequest.new({body: 'body_example'}) # TextsMeasureRequest | 

begin
  # How many SMS segments a message takes, before anything is saved.
  result = api_instance.texts_measure(texts_measure_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_measure: #{e}"
end
```

#### Using the texts_measure_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> texts_measure_with_http_info(texts_measure_request)

```ruby
begin
  # How many SMS segments a message takes, before anything is saved.
  data, status_code, headers = api_instance.texts_measure_with_http_info(texts_measure_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_measure_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **texts_measure_request** | [**TextsMeasureRequest**](TextsMeasureRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## texts_send

> Object texts_send(text_id)

Send a drafted text broadcast through Hermetica.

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

api_instance = LinkyHubApi::TextsApi.new
text_id = 'text_id_example' # String | 

begin
  # Send a drafted text broadcast through Hermetica.
  result = api_instance.texts_send(text_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_send: #{e}"
end
```

#### Using the texts_send_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> texts_send_with_http_info(text_id)

```ruby
begin
  # Send a drafted text broadcast through Hermetica.
  data, status_code, headers = api_instance.texts_send_with_http_info(text_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_send_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **text_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## texts_subscribers_create

> Object texts_subscribers_create(texts_subscribers_create_request)

Add a phone number to the text list, recording the consent wording the person agreed to.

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

api_instance = LinkyHubApi::TextsApi.new
texts_subscribers_create_request = LinkyHubApi::TextsSubscribersCreateRequest.new({phone: 'phone_example', consent_text: 'consent_text_example'}) # TextsSubscribersCreateRequest | 

begin
  # Add a phone number to the text list, recording the consent wording the person agreed to.
  result = api_instance.texts_subscribers_create(texts_subscribers_create_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_subscribers_create: #{e}"
end
```

#### Using the texts_subscribers_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> texts_subscribers_create_with_http_info(texts_subscribers_create_request)

```ruby
begin
  # Add a phone number to the text list, recording the consent wording the person agreed to.
  data, status_code, headers = api_instance.texts_subscribers_create_with_http_info(texts_subscribers_create_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_subscribers_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **texts_subscribers_create_request** | [**TextsSubscribersCreateRequest**](TextsSubscribersCreateRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## texts_subscribers_list

> <PagesList200Response> texts_subscribers_list

The text list, newest first (up to 500), with when and how each person consented.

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

api_instance = LinkyHubApi::TextsApi.new

begin
  # The text list, newest first (up to 500), with when and how each person consented.
  result = api_instance.texts_subscribers_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_subscribers_list: #{e}"
end
```

#### Using the texts_subscribers_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> texts_subscribers_list_with_http_info

```ruby
begin
  # The text list, newest first (up to 500), with when and how each person consented.
  data, status_code, headers = api_instance.texts_subscribers_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_subscribers_list_with_http_info: #{e}"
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


## texts_subscribers_opt_out

> Object texts_subscribers_opt_out(texts_subscribers_opt_out_request)

Stop texting a number. Idempotent; the consent record is kept.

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

api_instance = LinkyHubApi::TextsApi.new
texts_subscribers_opt_out_request = LinkyHubApi::TextsSubscribersOptOutRequest.new({phone: 'phone_example'}) # TextsSubscribersOptOutRequest | 

begin
  # Stop texting a number. Idempotent; the consent record is kept.
  result = api_instance.texts_subscribers_opt_out(texts_subscribers_opt_out_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_subscribers_opt_out: #{e}"
end
```

#### Using the texts_subscribers_opt_out_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> texts_subscribers_opt_out_with_http_info(texts_subscribers_opt_out_request)

```ruby
begin
  # Stop texting a number. Idempotent; the consent record is kept.
  data, status_code, headers = api_instance.texts_subscribers_opt_out_with_http_info(texts_subscribers_opt_out_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TextsApi->texts_subscribers_opt_out_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **texts_subscribers_opt_out_request** | [**TextsSubscribersOptOutRequest**](TextsSubscribersOptOutRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

