# LinkyHubApi::PagesThemeRequestThemeMotionProgress

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **position** | **String** |  | [optional] |
| **thickness** | **Integer** | Bar height in px, 1 to 12. | [optional] |
| **color** | **String** | Default: the theme accent. | [optional] |
| **gradient_to** | **String** | Second colour: the bar is a gradient from color to this. | [optional] |
| **track** | **String** | Colour behind the bar (the unfilled part). Default: none. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeMotionProgress.new(
  position: null,
  thickness: null,
  color: null,
  gradient_to: null,
  track: null
)
```

