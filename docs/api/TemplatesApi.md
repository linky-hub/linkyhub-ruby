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

> Object templates_submit(templates_submit_request)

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

begin
  # Submit the page’s layout and look to the template gallery. Links and text are stripped first.
  result = api_instance.templates_submit(templates_submit_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TemplatesApi->templates_submit: #{e}"
end
```

#### Using the templates_submit_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> templates_submit_with_http_info(templates_submit_request)

```ruby
begin
  # Submit the page’s layout and look to the template gallery. Links and text are stripped first.
  data, status_code, headers = api_instance.templates_submit_with_http_info(templates_submit_request)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## templates_withdraw

> Object templates_withdraw(template_id)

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

begin
  # Withdraw a submission that is still waiting for review.
  result = api_instance.templates_withdraw(template_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TemplatesApi->templates_withdraw: #{e}"
end
```

#### Using the templates_withdraw_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> templates_withdraw_with_http_info(template_id)

```ruby
begin
  # Withdraw a submission that is still waiting for review.
  data, status_code, headers = api_instance.templates_withdraw_with_http_info(template_id)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

