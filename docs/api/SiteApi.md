# LinkyHubApi::SiteApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**site_check**](SiteApi.md#site_check) | **GET** /site/check | Fetches your saved site address like a visitor and reports what would break the proxied page: status, redirects leaving the path, Set-Cookie, canonical mismatch, a CSP that blocks Linky Hub assets, and whether two assets from the HTML load. |
| [**site_get**](SiteApi.md#site_get) | **GET** /site | Serving the page on your own site: its address there (the canonical) and ready-made setups. A proxy must send the &#x60;x-linkhub-proxy: 1&#x60; header. |
| [**site_proxy_snippet**](SiteApi.md#site_proxy_snippet) | **GET** /site/proxy-snippet | One ready-made proxy setup for serving the page at a path on your site: nginx, cloudflare-worker, vercel, next, caddy (or iframe). Serves /path and /path/ without a redirect, rewrites redirects, strips Cookie/Authorization and Set-Cookie, answers only on your host. |
| [**site_update**](SiteApi.md#site_update) | **PUT** /site | Set where the page lives on your own site (Pro); search engines are pointed there. An empty siteUrl clears it. |


## site_check

> Object site_check(opts)

Fetches your saved site address like a visitor and reports what would break the proxied page: status, redirects leaving the path, Set-Cookie, canonical mismatch, a CSP that blocks Linky Hub assets, and whether two assets from the HTML load.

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

api_instance = LinkyHubApi::SiteApi.new
opts = {
  url: 'url_example' # String | 
}

begin
  # Fetches your saved site address like a visitor and reports what would break the proxied page: status, redirects leaving the path, Set-Cookie, canonical mismatch, a CSP that blocks Linky Hub assets, and whether two assets from the HTML load.
  result = api_instance.site_check(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SiteApi->site_check: #{e}"
end
```

#### Using the site_check_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> site_check_with_http_info(opts)

```ruby
begin
  # Fetches your saved site address like a visitor and reports what would break the proxied page: status, redirects leaving the path, Set-Cookie, canonical mismatch, a CSP that blocks Linky Hub assets, and whether two assets from the HTML load.
  data, status_code, headers = api_instance.site_check_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SiteApi->site_check_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **url** | **String** |  | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## site_get

> Object site_get(opts)

Serving the page on your own site: its address there (the canonical) and ready-made setups. A proxy must send the `x-linkhub-proxy: 1` header.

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

api_instance = LinkyHubApi::SiteApi.new
opts = {
  path: 'path_example', # String | 
  subpages: true # Boolean | 
}

begin
  # Serving the page on your own site: its address there (the canonical) and ready-made setups. A proxy must send the `x-linkhub-proxy: 1` header.
  result = api_instance.site_get(opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SiteApi->site_get: #{e}"
end
```

#### Using the site_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> site_get_with_http_info(opts)

```ruby
begin
  # Serving the page on your own site: its address there (the canonical) and ready-made setups. A proxy must send the `x-linkhub-proxy: 1` header.
  data, status_code, headers = api_instance.site_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SiteApi->site_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **path** | **String** |  | [optional] |
| **subpages** | **Boolean** |  | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## site_proxy_snippet

> Object site_proxy_snippet(platform, opts)

One ready-made proxy setup for serving the page at a path on your site: nginx, cloudflare-worker, vercel, next, caddy (or iframe). Serves /path and /path/ without a redirect, rewrites redirects, strips Cookie/Authorization and Set-Cookie, answers only on your host.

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

api_instance = LinkyHubApi::SiteApi.new
platform = 'nginx' # String | 
opts = {
  path: 'path_example', # String | 
  host: 'host_example', # String | 
  subpages: true # Boolean | 
}

begin
  # One ready-made proxy setup for serving the page at a path on your site: nginx, cloudflare-worker, vercel, next, caddy (or iframe). Serves /path and /path/ without a redirect, rewrites redirects, strips Cookie/Authorization and Set-Cookie, answers only on your host.
  result = api_instance.site_proxy_snippet(platform, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SiteApi->site_proxy_snippet: #{e}"
end
```

#### Using the site_proxy_snippet_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> site_proxy_snippet_with_http_info(platform, opts)

```ruby
begin
  # One ready-made proxy setup for serving the page at a path on your site: nginx, cloudflare-worker, vercel, next, caddy (or iframe). Serves /path and /path/ without a redirect, rewrites redirects, strips Cookie/Authorization and Set-Cookie, answers only on your host.
  data, status_code, headers = api_instance.site_proxy_snippet_with_http_info(platform, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SiteApi->site_proxy_snippet_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **platform** | **String** |  |  |
| **path** | **String** |  | [optional] |
| **host** | **String** |  | [optional] |
| **subpages** | **Boolean** |  | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## site_update

> Object site_update(site_update_request, opts)

Set where the page lives on your own site (Pro); search engines are pointed there. An empty siteUrl clears it.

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

api_instance = LinkyHubApi::SiteApi.new
site_update_request = LinkyHubApi::SiteUpdateRequest.new({site_url: 'site_url_example'}) # SiteUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Set where the page lives on your own site (Pro); search engines are pointed there. An empty siteUrl clears it.
  result = api_instance.site_update(site_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SiteApi->site_update: #{e}"
end
```

#### Using the site_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> site_update_with_http_info(site_update_request, opts)

```ruby
begin
  # Set where the page lives on your own site (Pro); search engines are pointed there. An empty siteUrl clears it.
  data, status_code, headers = api_instance.site_update_with_http_info(site_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling SiteApi->site_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **site_update_request** | [**SiteUpdateRequest**](SiteUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

