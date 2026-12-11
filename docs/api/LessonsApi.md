# LinkyHubApi::LessonsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**lessons_create**](LessonsApi.md#lessons_create) | **POST** /products/{productId}/lessons | Add a lesson at the end. A digital download becomes a course. |
| [**lessons_delete**](LessonsApi.md#lessons_delete) | **DELETE** /lessons/{lessonId} | Delete a lesson. |
| [**lessons_list**](LessonsApi.md#lessons_list) | **GET** /products/{productId}/lessons | A course’s lessons, in order. |
| [**lessons_move**](LessonsApi.md#lessons_move) | **POST** /lessons/{lessonId}/move | Move a lesson between two others of the same course (null for either end). |
| [**lessons_update**](LessonsApi.md#lessons_update) | **PATCH** /lessons/{lessonId} | Change a lesson. Only the fields sent change; null clears body or video. |


## lessons_create

> Object lessons_create(product_id, lessons_create_request, opts)

Add a lesson at the end. A digital download becomes a course.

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

api_instance = LinkyHubApi::LessonsApi.new
product_id = 'product_id_example' # String | 
lessons_create_request = LinkyHubApi::LessonsCreateRequest.new({title: 'title_example'}) # LessonsCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Add a lesson at the end. A digital download becomes a course.
  result = api_instance.lessons_create(product_id, lessons_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LessonsApi->lessons_create: #{e}"
end
```

#### Using the lessons_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> lessons_create_with_http_info(product_id, lessons_create_request, opts)

```ruby
begin
  # Add a lesson at the end. A digital download becomes a course.
  data, status_code, headers = api_instance.lessons_create_with_http_info(product_id, lessons_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LessonsApi->lessons_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **product_id** | **String** |  |  |
| **lessons_create_request** | [**LessonsCreateRequest**](LessonsCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## lessons_delete

> Object lessons_delete(lesson_id, opts)

Delete a lesson.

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

api_instance = LinkyHubApi::LessonsApi.new
lesson_id = 'lesson_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Delete a lesson.
  result = api_instance.lessons_delete(lesson_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LessonsApi->lessons_delete: #{e}"
end
```

#### Using the lessons_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> lessons_delete_with_http_info(lesson_id, opts)

```ruby
begin
  # Delete a lesson.
  data, status_code, headers = api_instance.lessons_delete_with_http_info(lesson_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LessonsApi->lessons_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **lesson_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## lessons_list

> <PagesList200Response> lessons_list(product_id)

A course’s lessons, in order.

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

api_instance = LinkyHubApi::LessonsApi.new
product_id = 'product_id_example' # String | 

begin
  # A course’s lessons, in order.
  result = api_instance.lessons_list(product_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LessonsApi->lessons_list: #{e}"
end
```

#### Using the lessons_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> lessons_list_with_http_info(product_id)

```ruby
begin
  # A course’s lessons, in order.
  data, status_code, headers = api_instance.lessons_list_with_http_info(product_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LessonsApi->lessons_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **product_id** | **String** |  |  |

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## lessons_move

> Object lessons_move(lesson_id, lessons_move_request, opts)

Move a lesson between two others of the same course (null for either end).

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

api_instance = LinkyHubApi::LessonsApi.new
lesson_id = 'lesson_id_example' # String | 
lessons_move_request = LinkyHubApi::LessonsMoveRequest.new({before_id: 'before_id_example', after_id: 'after_id_example'}) # LessonsMoveRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Move a lesson between two others of the same course (null for either end).
  result = api_instance.lessons_move(lesson_id, lessons_move_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LessonsApi->lessons_move: #{e}"
end
```

#### Using the lessons_move_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> lessons_move_with_http_info(lesson_id, lessons_move_request, opts)

```ruby
begin
  # Move a lesson between two others of the same course (null for either end).
  data, status_code, headers = api_instance.lessons_move_with_http_info(lesson_id, lessons_move_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LessonsApi->lessons_move_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **lesson_id** | **String** |  |  |
| **lessons_move_request** | [**LessonsMoveRequest**](LessonsMoveRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## lessons_update

> Object lessons_update(lesson_id, lessons_update_request, opts)

Change a lesson. Only the fields sent change; null clears body or video.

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

api_instance = LinkyHubApi::LessonsApi.new
lesson_id = 'lesson_id_example' # String | 
lessons_update_request = LinkyHubApi::LessonsUpdateRequest.new # LessonsUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Change a lesson. Only the fields sent change; null clears body or video.
  result = api_instance.lessons_update(lesson_id, lessons_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LessonsApi->lessons_update: #{e}"
end
```

#### Using the lessons_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> lessons_update_with_http_info(lesson_id, lessons_update_request, opts)

```ruby
begin
  # Change a lesson. Only the fields sent change; null clears body or video.
  data, status_code, headers = api_instance.lessons_update_with_http_info(lesson_id, lessons_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling LessonsApi->lessons_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **lesson_id** | **String** |  |  |
| **lessons_update_request** | [**LessonsUpdateRequest**](LessonsUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

