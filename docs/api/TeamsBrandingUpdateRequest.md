# LinkyHubApi::TeamsBrandingUpdateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **logo_url** | **String** | Null removes it. | [optional] |
| **brand_colors** | **Hash&lt;String, String&gt;** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::TeamsBrandingUpdateRequest.new(
  logo_url: null,
  brand_colors: null
)
```

