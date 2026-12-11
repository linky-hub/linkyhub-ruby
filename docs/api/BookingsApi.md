# LinkyHubApi::BookingsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**bookings_availability_get**](BookingsApi.md#bookings_availability_get) | **GET** /bookings/availability | The weekly windows booking blocks draw their slots from. |
| [**bookings_availability_set**](BookingsApi.md#bookings_availability_set) | **PUT** /bookings/availability | Replace the weekly availability. Minutes count from midnight in each rule’s time zone. |
| [**bookings_list**](BookingsApi.md#bookings_list) | **GET** /bookings | Upcoming and past bookings. Attendee details only with orders:read_customer. |


## bookings_availability_get

> Object bookings_availability_get

The weekly windows booking blocks draw their slots from.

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

api_instance = LinkyHubApi::BookingsApi.new

begin
  # The weekly windows booking blocks draw their slots from.
  result = api_instance.bookings_availability_get
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BookingsApi->bookings_availability_get: #{e}"
end
```

#### Using the bookings_availability_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> bookings_availability_get_with_http_info

```ruby
begin
  # The weekly windows booking blocks draw their slots from.
  data, status_code, headers = api_instance.bookings_availability_get_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BookingsApi->bookings_availability_get_with_http_info: #{e}"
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


## bookings_availability_set

> Object bookings_availability_set(bookings_availability_set_request, opts)

Replace the weekly availability. Minutes count from midnight in each rule’s time zone.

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

api_instance = LinkyHubApi::BookingsApi.new
bookings_availability_set_request = LinkyHubApi::BookingsAvailabilitySetRequest.new({rules: [LinkyHubApi::BookingsAvailabilitySetRequestRulesInner.new({day_of_week: 37, start_minute: 37, end_minute: 37, slot_minutes: 37, buffer_minutes: 37, timezone: 'timezone_example'})]}) # BookingsAvailabilitySetRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Replace the weekly availability. Minutes count from midnight in each rule’s time zone.
  result = api_instance.bookings_availability_set(bookings_availability_set_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BookingsApi->bookings_availability_set: #{e}"
end
```

#### Using the bookings_availability_set_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> bookings_availability_set_with_http_info(bookings_availability_set_request, opts)

```ruby
begin
  # Replace the weekly availability. Minutes count from midnight in each rule’s time zone.
  data, status_code, headers = api_instance.bookings_availability_set_with_http_info(bookings_availability_set_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BookingsApi->bookings_availability_set_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **bookings_availability_set_request** | [**BookingsAvailabilitySetRequest**](BookingsAvailabilitySetRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## bookings_list

> <PagesList200Response> bookings_list(opts)

Upcoming and past bookings. Attendee details only with orders:read_customer.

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

api_instance = LinkyHubApi::BookingsApi.new
opts = {
  since: Time.parse('2013-10-20T19:20:30+01:00') # Time | 
}

begin
  # Upcoming and past bookings. Attendee details only with orders:read_customer.
  result = api_instance.bookings_list(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BookingsApi->bookings_list: #{e}"
end
```

#### Using the bookings_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> bookings_list_with_http_info(opts)

```ruby
begin
  # Upcoming and past bookings. Attendee details only with orders:read_customer.
  data, status_code, headers = api_instance.bookings_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BookingsApi->bookings_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **since** | **Time** |  | [optional] |

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

