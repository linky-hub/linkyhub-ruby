# LinkyHubApi::ReviewsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**reviews_list**](ReviewsApi.md#reviews_list) | **GET** /reviews | Buyer reviews, newest first (100 at most). approved&#x3D;false lists those waiting for moderation. |
| [**reviews_moderate**](ReviewsApi.md#reviews_moderate) | **POST** /reviews/{reviewId} | Approve (shown on the product) or hide a review; delete removes it. |


## reviews_list

> <PagesList200Response> reviews_list(opts)

Buyer reviews, newest first (100 at most). approved=false lists those waiting for moderation.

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

api_instance = LinkyHubApi::ReviewsApi.new
opts = {
  approved: 'true', # String | 
  product_id: 'product_id_example' # String | 
}

begin
  # Buyer reviews, newest first (100 at most). approved=false lists those waiting for moderation.
  result = api_instance.reviews_list(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ReviewsApi->reviews_list: #{e}"
end
```

#### Using the reviews_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> reviews_list_with_http_info(opts)

```ruby
begin
  # Buyer reviews, newest first (100 at most). approved=false lists those waiting for moderation.
  data, status_code, headers = api_instance.reviews_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ReviewsApi->reviews_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **approved** | **String** |  | [optional] |
| **product_id** | **String** |  | [optional] |

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## reviews_moderate

> Object reviews_moderate(review_id, reviews_moderate_request, opts)

Approve (shown on the product) or hide a review; delete removes it.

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

api_instance = LinkyHubApi::ReviewsApi.new
review_id = 'review_id_example' # String | 
reviews_moderate_request = LinkyHubApi::ReviewsModerateRequest.new({action: 'approve'}) # ReviewsModerateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Approve (shown on the product) or hide a review; delete removes it.
  result = api_instance.reviews_moderate(review_id, reviews_moderate_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ReviewsApi->reviews_moderate: #{e}"
end
```

#### Using the reviews_moderate_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> reviews_moderate_with_http_info(review_id, reviews_moderate_request, opts)

```ruby
begin
  # Approve (shown on the product) or hide a review; delete removes it.
  data, status_code, headers = api_instance.reviews_moderate_with_http_info(review_id, reviews_moderate_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ReviewsApi->reviews_moderate_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **review_id** | **String** |  |  |
| **reviews_moderate_request** | [**ReviewsModerateRequest**](ReviewsModerateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

