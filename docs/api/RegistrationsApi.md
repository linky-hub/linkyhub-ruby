# LinkyHubApi::RegistrationsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**registrations_attendance**](RegistrationsApi.md#registrations_attendance) | **PUT** /registrations/{registrationId}/attendance | Check someone in at the door, or undo it. |


## registrations_attendance

> Object registrations_attendance(registration_id, registrations_attendance_request)

Check someone in at the door, or undo it.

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

api_instance = LinkyHubApi::RegistrationsApi.new
registration_id = 'registration_id_example' # String | 
registrations_attendance_request = LinkyHubApi::RegistrationsAttendanceRequest.new({attended: false}) # RegistrationsAttendanceRequest | 

begin
  # Check someone in at the door, or undo it.
  result = api_instance.registrations_attendance(registration_id, registrations_attendance_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling RegistrationsApi->registrations_attendance: #{e}"
end
```

#### Using the registrations_attendance_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> registrations_attendance_with_http_info(registration_id, registrations_attendance_request)

```ruby
begin
  # Check someone in at the door, or undo it.
  data, status_code, headers = api_instance.registrations_attendance_with_http_info(registration_id, registrations_attendance_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling RegistrationsApi->registrations_attendance_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **registration_id** | **String** |  |  |
| **registrations_attendance_request** | [**RegistrationsAttendanceRequest**](RegistrationsAttendanceRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

