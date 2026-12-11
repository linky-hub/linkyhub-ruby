# LinkyHubApi::PayoutsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**payouts_get**](PayoutsApi.md#payouts_get) | **GET** /payouts | Whether the creator can take payments, and through what. Read only, always. |
| [**payouts_paypal_disconnect**](PayoutsApi.md#payouts_paypal_disconnect) | **DELETE** /payouts/paypal | Stop taking PayPal payments. Personal API keys only. |
| [**payouts_paypal_onboarding**](PayoutsApi.md#payouts_paypal_onboarding) | **POST** /payouts/paypal/onboarding | A PayPal onboarding link to take PayPal payments. Open it in a browser. Personal API keys only. |
| [**payouts_refresh**](PayoutsApi.md#payouts_refresh) | **POST** /payouts/refresh | Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else. |
| [**payouts_stripe_dashboard**](PayoutsApi.md#payouts_stripe_dashboard) | **POST** /payouts/stripe/dashboard-link | A one-time sign-in link to the creator’s Stripe Express dashboard. Personal API keys only. |
| [**payouts_stripe_onboarding**](PayoutsApi.md#payouts_stripe_onboarding) | **POST** /payouts/stripe/onboarding | A one-time Stripe onboarding link to set up or finish card payouts. Open it in a browser. Personal API keys only. |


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


## payouts_paypal_disconnect

> Object payouts_paypal_disconnect(opts)

Stop taking PayPal payments. Personal API keys only.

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
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Stop taking PayPal payments. Personal API keys only.
  result = api_instance.payouts_paypal_disconnect(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_paypal_disconnect: #{e}"
end
```

#### Using the payouts_paypal_disconnect_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> payouts_paypal_disconnect_with_http_info(opts)

```ruby
begin
  # Stop taking PayPal payments. Personal API keys only.
  data, status_code, headers = api_instance.payouts_paypal_disconnect_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_paypal_disconnect_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## payouts_paypal_onboarding

> <PayoutsStripeOnboarding200Response> payouts_paypal_onboarding(opts)

A PayPal onboarding link to take PayPal payments. Open it in a browser. Personal API keys only.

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
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # A PayPal onboarding link to take PayPal payments. Open it in a browser. Personal API keys only.
  result = api_instance.payouts_paypal_onboarding(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_paypal_onboarding: #{e}"
end
```

#### Using the payouts_paypal_onboarding_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PayoutsStripeOnboarding200Response>, Integer, Hash)> payouts_paypal_onboarding_with_http_info(opts)

```ruby
begin
  # A PayPal onboarding link to take PayPal payments. Open it in a browser. Personal API keys only.
  data, status_code, headers = api_instance.payouts_paypal_onboarding_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PayoutsStripeOnboarding200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_paypal_onboarding_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

[**PayoutsStripeOnboarding200Response**](PayoutsStripeOnboarding200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## payouts_refresh

> Object payouts_refresh(opts)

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
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else.
  result = api_instance.payouts_refresh(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_refresh: #{e}"
end
```

#### Using the payouts_refresh_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> payouts_refresh_with_http_info(opts)

```ruby
begin
  # Re-read payout status from Stripe and PayPal, then read it with payouts.get. Changes nothing else.
  data, status_code, headers = api_instance.payouts_refresh_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_refresh_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## payouts_stripe_dashboard

> <PayoutsStripeOnboarding200Response> payouts_stripe_dashboard(opts)

A one-time sign-in link to the creator’s Stripe Express dashboard. Personal API keys only.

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
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # A one-time sign-in link to the creator’s Stripe Express dashboard. Personal API keys only.
  result = api_instance.payouts_stripe_dashboard(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_stripe_dashboard: #{e}"
end
```

#### Using the payouts_stripe_dashboard_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PayoutsStripeOnboarding200Response>, Integer, Hash)> payouts_stripe_dashboard_with_http_info(opts)

```ruby
begin
  # A one-time sign-in link to the creator’s Stripe Express dashboard. Personal API keys only.
  data, status_code, headers = api_instance.payouts_stripe_dashboard_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PayoutsStripeOnboarding200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_stripe_dashboard_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

[**PayoutsStripeOnboarding200Response**](PayoutsStripeOnboarding200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## payouts_stripe_onboarding

> <PayoutsStripeOnboarding200Response> payouts_stripe_onboarding(opts)

A one-time Stripe onboarding link to set up or finish card payouts. Open it in a browser. Personal API keys only.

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
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # A one-time Stripe onboarding link to set up or finish card payouts. Open it in a browser. Personal API keys only.
  result = api_instance.payouts_stripe_onboarding(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_stripe_onboarding: #{e}"
end
```

#### Using the payouts_stripe_onboarding_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PayoutsStripeOnboarding200Response>, Integer, Hash)> payouts_stripe_onboarding_with_http_info(opts)

```ruby
begin
  # A one-time Stripe onboarding link to set up or finish card payouts. Open it in a browser. Personal API keys only.
  data, status_code, headers = api_instance.payouts_stripe_onboarding_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PayoutsStripeOnboarding200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling PayoutsApi->payouts_stripe_onboarding_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

[**PayoutsStripeOnboarding200Response**](PayoutsStripeOnboarding200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

