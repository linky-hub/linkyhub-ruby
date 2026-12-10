# LinkyHubApi::ExperimentsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**experiments_create**](ExperimentsApi.md#experiments_create) | **POST** /experiments | Start an A/B test on a block (stopped until started). Both variants begin as the block’s current settings. |
| [**experiments_delete**](ExperimentsApi.md#experiments_delete) | **DELETE** /experiments/{experimentId} | Delete a test and its numbers. The block keeps its current settings. |
| [**experiments_list**](ExperimentsApi.md#experiments_list) | **GET** /experiments | A/B tests on the main page, each variant with impressions, conversions and rate. |
| [**experiments_promote**](ExperimentsApi.md#experiments_promote) | **POST** /experiments/{experimentId}/promote | Make a variant the block’s real settings and stop the test. |
| [**experiments_start**](ExperimentsApi.md#experiments_start) | **POST** /experiments/{experimentId}/start | Start (or resume) showing the variants to visitors. |
| [**experiments_stop**](ExperimentsApi.md#experiments_stop) | **POST** /experiments/{experimentId}/stop | Stop the test; every visitor sees the block as it is. |
| [**experiments_update_variant**](ExperimentsApi.md#experiments_update_variant) | **PATCH** /experiments/variants/{variantId} | Change a variant’s block settings and its share of traffic. |


## experiments_create

> Object experiments_create(experiments_create_request)

Start an A/B test on a block (stopped until started). Both variants begin as the block’s current settings.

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

api_instance = LinkyHubApi::ExperimentsApi.new
experiments_create_request = LinkyHubApi::ExperimentsCreateRequest.new({block_id: 'block_id_example', name: 'name_example'}) # ExperimentsCreateRequest | 

begin
  # Start an A/B test on a block (stopped until started). Both variants begin as the block’s current settings.
  result = api_instance.experiments_create(experiments_create_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_create: #{e}"
end
```

#### Using the experiments_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> experiments_create_with_http_info(experiments_create_request)

```ruby
begin
  # Start an A/B test on a block (stopped until started). Both variants begin as the block’s current settings.
  data, status_code, headers = api_instance.experiments_create_with_http_info(experiments_create_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **experiments_create_request** | [**ExperimentsCreateRequest**](ExperimentsCreateRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## experiments_delete

> Object experiments_delete(experiment_id)

Delete a test and its numbers. The block keeps its current settings.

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

api_instance = LinkyHubApi::ExperimentsApi.new
experiment_id = 'experiment_id_example' # String | 

begin
  # Delete a test and its numbers. The block keeps its current settings.
  result = api_instance.experiments_delete(experiment_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_delete: #{e}"
end
```

#### Using the experiments_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> experiments_delete_with_http_info(experiment_id)

```ruby
begin
  # Delete a test and its numbers. The block keeps its current settings.
  data, status_code, headers = api_instance.experiments_delete_with_http_info(experiment_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **experiment_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## experiments_list

> <PagesList200Response> experiments_list

A/B tests on the main page, each variant with impressions, conversions and rate.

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

api_instance = LinkyHubApi::ExperimentsApi.new

begin
  # A/B tests on the main page, each variant with impressions, conversions and rate.
  result = api_instance.experiments_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_list: #{e}"
end
```

#### Using the experiments_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> experiments_list_with_http_info

```ruby
begin
  # A/B tests on the main page, each variant with impressions, conversions and rate.
  data, status_code, headers = api_instance.experiments_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_list_with_http_info: #{e}"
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


## experiments_promote

> Object experiments_promote(experiment_id, experiments_promote_request)

Make a variant the block’s real settings and stop the test.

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

api_instance = LinkyHubApi::ExperimentsApi.new
experiment_id = 'experiment_id_example' # String | 
experiments_promote_request = LinkyHubApi::ExperimentsPromoteRequest.new({variant_id: 'variant_id_example'}) # ExperimentsPromoteRequest | 

begin
  # Make a variant the block’s real settings and stop the test.
  result = api_instance.experiments_promote(experiment_id, experiments_promote_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_promote: #{e}"
end
```

#### Using the experiments_promote_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> experiments_promote_with_http_info(experiment_id, experiments_promote_request)

```ruby
begin
  # Make a variant the block’s real settings and stop the test.
  data, status_code, headers = api_instance.experiments_promote_with_http_info(experiment_id, experiments_promote_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_promote_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **experiment_id** | **String** |  |  |
| **experiments_promote_request** | [**ExperimentsPromoteRequest**](ExperimentsPromoteRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## experiments_start

> Object experiments_start(experiment_id)

Start (or resume) showing the variants to visitors.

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

api_instance = LinkyHubApi::ExperimentsApi.new
experiment_id = 'experiment_id_example' # String | 

begin
  # Start (or resume) showing the variants to visitors.
  result = api_instance.experiments_start(experiment_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_start: #{e}"
end
```

#### Using the experiments_start_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> experiments_start_with_http_info(experiment_id)

```ruby
begin
  # Start (or resume) showing the variants to visitors.
  data, status_code, headers = api_instance.experiments_start_with_http_info(experiment_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_start_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **experiment_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## experiments_stop

> Object experiments_stop(experiment_id)

Stop the test; every visitor sees the block as it is.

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

api_instance = LinkyHubApi::ExperimentsApi.new
experiment_id = 'experiment_id_example' # String | 

begin
  # Stop the test; every visitor sees the block as it is.
  result = api_instance.experiments_stop(experiment_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_stop: #{e}"
end
```

#### Using the experiments_stop_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> experiments_stop_with_http_info(experiment_id)

```ruby
begin
  # Stop the test; every visitor sees the block as it is.
  data, status_code, headers = api_instance.experiments_stop_with_http_info(experiment_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_stop_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **experiment_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## experiments_update_variant

> Object experiments_update_variant(variant_id, experiments_update_variant_request)

Change a variant’s block settings and its share of traffic.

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

api_instance = LinkyHubApi::ExperimentsApi.new
variant_id = 'variant_id_example' # String | 
experiments_update_variant_request = LinkyHubApi::ExperimentsUpdateVariantRequest.new({settings: 3.56, weight: 37}) # ExperimentsUpdateVariantRequest | 

begin
  # Change a variant’s block settings and its share of traffic.
  result = api_instance.experiments_update_variant(variant_id, experiments_update_variant_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_update_variant: #{e}"
end
```

#### Using the experiments_update_variant_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> experiments_update_variant_with_http_info(variant_id, experiments_update_variant_request)

```ruby
begin
  # Change a variant’s block settings and its share of traffic.
  data, status_code, headers = api_instance.experiments_update_variant_with_http_info(variant_id, experiments_update_variant_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ExperimentsApi->experiments_update_variant_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **variant_id** | **String** |  |  |
| **experiments_update_variant_request** | [**ExperimentsUpdateVariantRequest**](ExperimentsUpdateVariantRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

