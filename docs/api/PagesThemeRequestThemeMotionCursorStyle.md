# LinkyHubApi::PagesThemeRequestThemeMotionCursorStyle

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **size** | **Integer** | In px. Default per cursor: dot 10, ring 32, glow 160, emoji 24. | [optional] |
| **color** | **String** | Default: the theme accent. | [optional] |
| **border_width** | **Integer** | Ring border, px. | [optional] |
| **smoothing** | **Float** | How far the ring/glow lags behind the pointer, 0 (none) to 0.9. Dot never lags. | [optional] |
| **blend_mode** | **String** | difference inverts what is underneath. | [optional] |
| **hover_scale** | **Float** | Grows by this much over links and buttons, 1 to 3. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeMotionCursorStyle.new(
  size: null,
  color: null,
  border_width: null,
  smoothing: null,
  blend_mode: null,
  hover_scale: null
)
```

