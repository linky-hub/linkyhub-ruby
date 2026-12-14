# LinkyHubApi::QrApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**qr_get**](QrApi.md#qr_get) | **GET** /qr | An SVG QR code pointing at the creator’s page, in their colours and optionally with their avatar. |


## qr_get

> Object qr_get(opts)

An SVG QR code pointing at the creator’s page, in their colours and optionally with their avatar.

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

api_instance = LinkyHubApi::QrApi.new
opts = {
  foreground: 'foreground_example', # String | 
  background: 'background_example', # String | 
  size: 56, # Integer | 
  logo: true, # Boolean | 
  margin: 56, # Integer | 
  track: true, # Boolean | 
  utm_medium: 'utm_medium_example', # String | 
  short_link_id: 'short_link_id_example' # String | 
}

begin
  # An SVG QR code pointing at the creator’s page, in their colours and optionally with their avatar.
  result = api_instance.qr_get(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling QrApi->qr_get: #{e}"
end
```

#### Using the qr_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> qr_get_with_http_info(opts)

```ruby
begin
  # An SVG QR code pointing at the creator’s page, in their colours and optionally with their avatar.
  data, status_code, headers = api_instance.qr_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling QrApi->qr_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **foreground** | **String** |  | [optional] |
| **background** | **String** |  | [optional] |
| **size** | **Integer** |  | [optional] |
| **logo** | **Boolean** |  | [optional] |
| **margin** | **Integer** |  | [optional] |
| **track** | **Boolean** |  | [optional] |
| **utm_medium** | **String** |  | [optional] |
| **short_link_id** | **String** |  | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

