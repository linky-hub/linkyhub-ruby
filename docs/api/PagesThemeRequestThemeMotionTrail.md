# LinkyHubApi::PagesThemeRequestThemeMotionTrail

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **size** | **Integer** | px, 2 to 40 | [optional] |
| **color** | **String** | Default: the theme accent. | [optional] |
| **count** | **Integer** | Most dots on screen at once. | [optional] |
| **spacing_ms** | **Integer** | Minimum time between dots. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeMotionTrail.new(
  size: null,
  color: null,
  count: null,
  spacing_ms: null
)
```

