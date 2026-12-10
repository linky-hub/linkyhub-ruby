# LinkyHubApi::PayoutsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**payouts_get**](PayoutsApi.md#payouts_get) | **GET** /payouts | Whether the creator can take payments, and through what. Read only, always. |
| [**payouts_refresh**](PayoutsApi.md#payouts_refresh) | **POST** /payouts/refresh | Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else. |


## payouts_get

> Object payouts_get

Whether the creator can take payments, and through what. Read only, always.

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

api_instance = LinkyHubApi::PayoutsApi.new

begin
  # Whether the creator can take payments, and through what. Read only, always.
  result = api_instance.payouts_get
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_get: #{e}"
end
```

#### Using the payouts_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> payouts_get_with_http_info

```ruby
begin
  # Whether the creator can take payments, and through what. Read only, always.
  data, status_code, headers = api_instance.payouts_get_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_get_with_http_info: #{e}"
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


## payouts_refresh

> Object payouts_refresh

Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else.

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

api_instance = LinkyHubApi::PayoutsApi.new

begin
  # Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else.
  result = api_instance.payouts_refresh
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_refresh: #{e}"
end
```

#### Using the payouts_refresh_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> payouts_refresh_with_http_info

```ruby
begin
  # Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else.
  data, status_code, headers = api_instance.payouts_refresh_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_refresh_with_http_info: #{e}"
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

