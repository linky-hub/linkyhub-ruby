# LinkyHubApi::AnalyticsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**analytics_earnings**](AnalyticsApi.md#analytics_earnings) | **GET** /analytics/earnings | The blocks that earned over a range, richest first, with revenue per click. |
| [**analytics_export**](AnalyticsApi.md#analytics_export) | **GET** /analytics/export | The analytics screen as CSV, clamped to the plan’s retention like the dashboard download. |
| [**analytics_get**](AnalyticsApi.md#analytics_get) | **GET** /analytics | Views, visitors and clicks for the main page over a range, with breakdowns. Aggregates only, never visitors. |
| [**analytics_link**](AnalyticsApi.md#analytics_link) | **GET** /analytics/links/{linkId} | One page link over a range: daily clicks against page views (CTR), and clicks by country, device, source and campaign. |


## analytics_earnings

> Object analytics_earnings(opts)

The blocks that earned over a range, richest first, with revenue per click.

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

api_instance = LinkyHubApi::AnalyticsApi.new
opts = {
  range: '7d' # String | 
}

begin
  # The blocks that earned over a range, richest first, with revenue per click.
  result = api_instance.analytics_earnings(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_earnings: #{e}"
end
```

#### Using the analytics_earnings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> analytics_earnings_with_http_info(opts)

```ruby
begin
  # The blocks that earned over a range, richest first, with revenue per click.
  data, status_code, headers = api_instance.analytics_earnings_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_earnings_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **range** | **String** |  | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## analytics_export

> Object analytics_export(opts)

The analytics screen as CSV, clamped to the plan’s retention like the dashboard download.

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

api_instance = LinkyHubApi::AnalyticsApi.new
opts = {
  range: '7d' # String | 
}

begin
  # The analytics screen as CSV, clamped to the plan’s retention like the dashboard download.
  result = api_instance.analytics_export(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_export: #{e}"
end
```

#### Using the analytics_export_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> analytics_export_with_http_info(opts)

```ruby
begin
  # The analytics screen as CSV, clamped to the plan’s retention like the dashboard download.
  data, status_code, headers = api_instance.analytics_export_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_export_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **range** | **String** |  | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## analytics_get

> Object analytics_get(opts)

Views, visitors and clicks for the main page over a range, with breakdowns. Aggregates only, never visitors.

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

api_instance = LinkyHubApi::AnalyticsApi.new
opts = {
  range: '7d' # String | 
}

begin
  # Views, visitors and clicks for the main page over a range, with breakdowns. Aggregates only, never visitors.
  result = api_instance.analytics_get(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_get: #{e}"
end
```

#### Using the analytics_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> analytics_get_with_http_info(opts)

```ruby
begin
  # Views, visitors and clicks for the main page over a range, with breakdowns. Aggregates only, never visitors.
  data, status_code, headers = api_instance.analytics_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **range** | **String** |  | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## analytics_link

> Object analytics_link(link_id, opts)

One page link over a range: daily clicks against page views (CTR), and clicks by country, device, source and campaign.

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

api_instance = LinkyHubApi::AnalyticsApi.new
link_id = 'link_id_example' # String | 
opts = {
  range: '7d' # String | 
}

begin
  # One page link over a range: daily clicks against page views (CTR), and clicks by country, device, source and campaign.
  result = api_instance.analytics_link(link_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_link: #{e}"
end
```

#### Using the analytics_link_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> analytics_link_with_http_info(link_id, opts)

```ruby
begin
  # One page link over a range: daily clicks against page views (CTR), and clicks by country, device, source and campaign.
  data, status_code, headers = api_instance.analytics_link_with_http_info(link_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling AnalyticsApi->analytics_link_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **link_id** | **String** |  |  |
| **range** | **String** |  | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

