# LinkyHubApi::LinksCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **destination** | **String** |  |  |
| **slug** | **String** |  | [optional] |
| **title** | **String** |  | [optional] |
| **utm_source** | **String** |  | [optional] |
| **utm_medium** | **String** |  | [optional] |
| **utm_campaign** | **String** |  | [optional] |
| **utm_term** | **String** |  | [optional] |
| **utm_content** | **String** |  | [optional] |
| **expires_at** | **Time** | After this the link stops redirecting. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::LinksCreateRequest.new(
  destination: null,
  slug: null,
  title: null,
  utm_source: null,
  utm_medium: null,
  utm_campaign: null,
  utm_term: null,
  utm_content: null,
  expires_at: null
)
```

