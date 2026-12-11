# LinkyHubApi::TemplatesApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**templates_list**](TemplatesApi.md#templates_list) | **GET** /templates | Templates that can be applied to a page, with a preview of each and whether the plan allows it. |
| [**templates_submissions**](TemplatesApi.md#templates_submissions) | **GET** /templates/submissions | Templates the creator has submitted to the gallery, and where each is in review. |
| [**templates_submit**](TemplatesApi.md#templates_submit) | **POST** /templates/submissions | Submit the page’s layout and look to the template gallery. Links and text are stripped first. |
| [**templates_withdraw**](TemplatesApi.md#templates_withdraw) | **DELETE** /templates/submissions/{templateId} | Withdraw a submission that is still waiting for review. |


## templates_list

> <PagesList200Response> templates_list

Templates that can be applied to a page, with a preview of each and whether the plan allows it.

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

api_instance = LinkyHubApi::TemplatesApi.new

begin
  # Templates that can be applied to a page, with a preview of each and whether the plan allows it.
  result = api_instance.templates_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TemplatesApi->templates_list: #{e}"
end
```

#### Using the templates_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> templates_list_with_http_info

```ruby
begin
  # Templates that can be applied to a page, with a preview of each and whether the plan allows it.
  data, status_code, headers = api_instance.templates_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TemplatesApi->templates_list_with_http_info: #{e}"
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


## templates_submissions

> Object templates_submissions

Templates the creator has submitted to the gallery, and where each is in review.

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

api_instance = LinkyHubApi::TemplatesApi.new

begin
  # Templates the creator has submitted to the gallery, and where each is in review.
  result = api_instance.templates_submissions
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TemplatesApi->templates_submissions: #{e}"
end
```

#### Using the templates_submissions_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> templates_submissions_with_http_info

```ruby
begin
  # Templates the creator has submitted to the gallery, and where each is in review.
  data, status_code, headers = api_instance.templates_submissions_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TemplatesApi->templates_submissions_with_http_info: #{e}"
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


## templates_submit

> Object templates_submit(templates_submit_request, opts)

Submit the page’s layout and look to the template gallery. Links and text are stripped first.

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

api_instance = LinkyHubApi::TemplatesApi.new
templates_submit_request = LinkyHubApi::TemplatesSubmitRequest.new({name: 'name_example', description: 'description_example', category: 'CREATOR'}) # TemplatesSubmitRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Submit the page’s layout and look to the template gallery. Links and text are stripped first.
  result = api_instance.templates_submit(templates_submit_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TemplatesApi->templates_submit: #{e}"
end
```

#### Using the templates_submit_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> templates_submit_with_http_info(templates_submit_request, opts)

```ruby
begin
  # Submit the page’s layout and look to the template gallery. Links and text are stripped first.
  data, status_code, headers = api_instance.templates_submit_with_http_info(templates_submit_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TemplatesApi->templates_submit_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **templates_submit_request** | [**TemplatesSubmitRequest**](TemplatesSubmitRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## templates_withdraw

> Object templates_withdraw(template_id, opts)

Withdraw a submission that is still waiting for review.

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

api_instance = LinkyHubApi::TemplatesApi.new
template_id = 'template_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Withdraw a submission that is still waiting for review.
  result = api_instance.templates_withdraw(template_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TemplatesApi->templates_withdraw: #{e}"
end
```

#### Using the templates_withdraw_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> templates_withdraw_with_http_info(template_id, opts)

```ruby
begin
  # Withdraw a submission that is still waiting for review.
  data, status_code, headers = api_instance.templates_withdraw_with_http_info(template_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TemplatesApi->templates_withdraw_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

