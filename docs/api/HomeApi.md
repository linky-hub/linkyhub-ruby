# LinkyHubApi::HomeApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**home_get**](HomeApi.md#home_get) | **GET** /home | The dashboard home: page status, block and link counts, and the setup checklist. |


## home_get

> Object home_get

The dashboard home: page status, block and link counts, and the setup checklist.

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

api_instance = LinkyHubApi::HomeApi.new

begin
  # The dashboard home: page status, block and link counts, and the setup checklist.
  result = api_instance.home_get
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling HomeApi->home_get: #{e}"
end
```

#### Using the home_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> home_get_with_http_info

```ruby
begin
  # The dashboard home: page status, block and link counts, and the setup checklist.
  data, status_code, headers = api_instance.home_get_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling HomeApi->home_get_with_http_info: #{e}"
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

