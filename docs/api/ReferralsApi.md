# LinkyHubApi::ReferralsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**referrals_get**](ReferralsApi.md#referrals_get) | **GET** /referrals | The creator’s own link for referring other creators to Linky Hub, with clicks and sign-ups. |


## referrals_get

> Object referrals_get

The creator’s own link for referring other creators to Linky Hub, with clicks and sign-ups.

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

api_instance = LinkyHubApi::ReferralsApi.new

begin
  # The creator’s own link for referring other creators to Linky Hub, with clicks and sign-ups.
  result = api_instance.referrals_get
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ReferralsApi->referrals_get: #{e}"
end
```

#### Using the referrals_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> referrals_get_with_http_info

```ruby
begin
  # The creator’s own link for referring other creators to Linky Hub, with clicks and sign-ups.
  data, status_code, headers = api_instance.referrals_get_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ReferralsApi->referrals_get_with_http_info: #{e}"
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

