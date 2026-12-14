# LinkyHubApi::FormsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**forms_list**](FormsApi.md#forms_list) | **GET** /forms | FORM blocks on the creator’s pages, each with its number of saved answers. |
| [**forms_submissions_answer**](FormsApi.md#forms_submissions_answer) | **POST** /form-submissions/{submissionId}/answer | Answer a question sent through an ASK block. Emails the asker the first time when the block has emailAnswers on; public shows it under the block when publishAnswers is on. Answering a paid question (paid.enabled) stops its auto-refund clock. |
| [**forms_submissions_delete**](FormsApi.md#forms_submissions_delete) | **DELETE** /form-submissions/{submissionId} | Delete one saved form answer. |
| [**forms_submissions_list**](FormsApi.md#forms_submissions_list) | **GET** /forms/{blockId}/submissions | Answers saved by a FORM block, newest first. data holds each answer keyed by field label. |


## forms_list

> <PagesList200Response> forms_list

FORM blocks on the creator’s pages, each with its number of saved answers.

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

api_instance = LinkyHubApi::FormsApi.new

begin
  # FORM blocks on the creator’s pages, each with its number of saved answers.
  result = api_instance.forms_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling FormsApi->forms_list: #{e}"
end
```

#### Using the forms_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> forms_list_with_http_info

```ruby
begin
  # FORM blocks on the creator’s pages, each with its number of saved answers.
  data, status_code, headers = api_instance.forms_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling FormsApi->forms_list_with_http_info: #{e}"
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


## forms_submissions_answer

> Object forms_submissions_answer(submission_id, forms_submissions_answer_request, opts)

Answer a question sent through an ASK block. Emails the asker the first time when the block has emailAnswers on; public shows it under the block when publishAnswers is on. Answering a paid question (paid.enabled) stops its auto-refund clock.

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

api_instance = LinkyHubApi::FormsApi.new
submission_id = 'submission_id_example' # String | 
forms_submissions_answer_request = LinkyHubApi::FormsSubmissionsAnswerRequest.new({answer: 'answer_example'}) # FormsSubmissionsAnswerRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Answer a question sent through an ASK block. Emails the asker the first time when the block has emailAnswers on; public shows it under the block when publishAnswers is on. Answering a paid question (paid.enabled) stops its auto-refund clock.
  result = api_instance.forms_submissions_answer(submission_id, forms_submissions_answer_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling FormsApi->forms_submissions_answer: #{e}"
end
```

#### Using the forms_submissions_answer_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> forms_submissions_answer_with_http_info(submission_id, forms_submissions_answer_request, opts)

```ruby
begin
  # Answer a question sent through an ASK block. Emails the asker the first time when the block has emailAnswers on; public shows it under the block when publishAnswers is on. Answering a paid question (paid.enabled) stops its auto-refund clock.
  data, status_code, headers = api_instance.forms_submissions_answer_with_http_info(submission_id, forms_submissions_answer_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling FormsApi->forms_submissions_answer_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **submission_id** | **String** |  |  |
| **forms_submissions_answer_request** | [**FormsSubmissionsAnswerRequest**](FormsSubmissionsAnswerRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## forms_submissions_delete

> Object forms_submissions_delete(submission_id, opts)

Delete one saved form answer.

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

api_instance = LinkyHubApi::FormsApi.new
submission_id = 'submission_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Delete one saved form answer.
  result = api_instance.forms_submissions_delete(submission_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling FormsApi->forms_submissions_delete: #{e}"
end
```

#### Using the forms_submissions_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> forms_submissions_delete_with_http_info(submission_id, opts)

```ruby
begin
  # Delete one saved form answer.
  data, status_code, headers = api_instance.forms_submissions_delete_with_http_info(submission_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling FormsApi->forms_submissions_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **submission_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## forms_submissions_list

> <PagesList200Response> forms_submissions_list(block_id, opts)

Answers saved by a FORM block, newest first. data holds each answer keyed by field label.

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

api_instance = LinkyHubApi::FormsApi.new
block_id = 'block_id_example' # String | 
opts = {
  limit: 56, # Integer | 
  cursor: 'cursor_example' # String | 
}

begin
  # Answers saved by a FORM block, newest first. data holds each answer keyed by field label.
  result = api_instance.forms_submissions_list(block_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling FormsApi->forms_submissions_list: #{e}"
end
```

#### Using the forms_submissions_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> forms_submissions_list_with_http_info(block_id, opts)

```ruby
begin
  # Answers saved by a FORM block, newest first. data holds each answer keyed by field label.
  data, status_code, headers = api_instance.forms_submissions_list_with_http_info(block_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling FormsApi->forms_submissions_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **block_id** | **String** |  |  |
| **limit** | **Integer** |  | [optional] |
| **cursor** | **String** |  | [optional] |

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

