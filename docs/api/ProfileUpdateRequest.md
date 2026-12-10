# LinkyHubApi::ProfileUpdateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **display_name** | **String** |  | [optional] |
| **bio** | **String** |  | [optional] |
| **social_links** | [**Array&lt;ProfileUpdateRequestSocialLinksInner&gt;**](ProfileUpdateRequestSocialLinksInner.md) |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::ProfileUpdateRequest.new(
  display_name: null,
  bio: null,
  social_links: null
)
```

