# LinkyHubApi::DraftsSaveRequestProfile

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **display_name** | **String** |  | [optional] |
| **bio** | **String** |  | [optional] |
| **avatar** | **String** |  | [optional] |
| **socials** | **Hash&lt;String, String&gt;** | Platform → URL, in display order. Replaces the whole set. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::DraftsSaveRequestProfile.new(
  display_name: null,
  bio: null,
  avatar: null,
  socials: null
)
```

