# LinkyHubApi::AccountApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**account_export**](AccountApi.md#account_export) | **GET** /export | The full account export, as the dashboard download: no passwords, sessions or tokens. |


## account_export

> Object account_export

The full account export, as the dashboard download: no passwords, sessions or tokens.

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

api_instance = LinkyHubApi::AccountApi.new

begin
  # The full account export, as the dashboard download: no passwords, sessions or tokens.
  result = api_instance.account_export
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AccountApi->account_export: #{e}"
end
```

#### Using the account_export_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> account_export_with_http_info

```ruby
begin
  # The full account export, as the dashboard download: no passwords, sessions or tokens.
  data, status_code, headers = api_instance.account_export_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AccountApi->account_export_with_http_info: #{e}"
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

