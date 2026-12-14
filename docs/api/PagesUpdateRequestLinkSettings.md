# LinkyHubApi::PagesUpdateRequestLinkSettings

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **link_routing** | **String** |  | [optional] |
| **utm_source** | **String** |  | [optional] |
| **utm_medium** | **String** |  | [optional] |
| **utm_campaign** | **String** |  | [optional] |
| **utm_content** | **String** |  | [optional] |
| **default_follow** | **String** |  | [optional] |
| **auto_sponsored** | **Boolean** |  | [optional] |
| **sponsored_domains** | **Array&lt;String&gt;** |  | [optional] |
| **follow_domains** | **Array&lt;String&gt;** |  | [optional] |
| **nofollow_domains** | **Array&lt;String&gt;** |  | [optional] |
| **default_gate** | **String** | Mark every link on the page as sensitive or age-restricted (links can override). | [optional] |
| **attribution_days** | **Integer** | Credit a sale to the last link clicked within this many days (0 &#x3D; off). | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesUpdateRequestLinkSettings.new(
  link_routing: null,
  utm_source: null,
  utm_medium: null,
  utm_campaign: null,
  utm_content: null,
  default_follow: null,
  auto_sponsored: null,
  sponsored_domains: null,
  follow_domains: null,
  nofollow_domains: null,
  default_gate: null,
  attribution_days: null
)
```

