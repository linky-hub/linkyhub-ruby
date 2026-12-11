# LinkyHubApi::PageSpecApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**page_spec_schema**](PageSpecApi.md#page_spec_schema) | **GET** /page-spec/schema | The page spec format (page-as-code) as JSON Schema: what pages.plan and pages.apply take and pages.export returns. |


## page_spec_schema

> Object page_spec_schema

The page spec format (page-as-code) as JSON Schema: what pages.plan and pages.apply take and pages.export returns.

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

api_instance = LinkyHubApi::PageSpecApi.new

begin
  # The page spec format (page-as-code) as JSON Schema: what pages.plan and pages.apply take and pages.export returns.
  result = api_instance.page_spec_schema
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PageSpecApi->page_spec_schema: #{e}"
end
```

#### Using the page_spec_schema_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> page_spec_schema_with_http_info

```ruby
begin
  # The page spec format (page-as-code) as JSON Schema: what pages.plan and pages.apply take and pages.export returns.
  data, status_code, headers = api_instance.page_spec_schema_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PageSpecApi->page_spec_schema_with_http_info: #{e}"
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

