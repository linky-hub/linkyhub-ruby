# LinkyHubApi::LinksOptionsRequestRules

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ios_url** | **String** |  | [optional] |
| **android_url** | **String** |  | [optional] |
| **desktop_url** | **String** |  | [optional] |
| **geo_urls** | [**Array&lt;LinksOptionsRequestRulesGeoUrlsInner&gt;**](LinksOptionsRequestRulesGeoUrlsInner.md) |  | [optional] |
| **app_open** | **String** |  | [optional] |
| **app_open_label** | **String** |  | [optional] |
| **app_web_label** | **String** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::LinksOptionsRequestRules.new(
  ios_url: null,
  android_url: null,
  desktop_url: null,
  geo_urls: null,
  app_open: null,
  app_open_label: null,
  app_web_label: null
)
```

