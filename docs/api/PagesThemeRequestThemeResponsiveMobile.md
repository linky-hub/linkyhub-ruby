# LinkyHubApi::PagesThemeRequestThemeResponsiveMobile

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **background_type** | **String** |  | [optional] |
| **background_color** | **String** | Use a colour like #4f46e5, #4f46e580 (with transparency), rgb(79 70 229 / 50%), hsl(243 75% 59%), oklch(0.51 0.23 277) or a name like white. | [optional] |
| **background_image_url** | **String** |  | [optional] |
| **background_video_url** | **String** |  | [optional] |
| **background_config** | **Object** |  | [optional] |
| **typography** | [**PagesThemeRequestThemeResponsiveMobileTypography**](PagesThemeRequestThemeResponsiveMobileTypography.md) |  | [optional] |
| **max_width** | **Integer** | Content column width in px. | [optional] |
| **components** | [**PagesThemeRequestThemeResponsiveMobileComponents**](PagesThemeRequestThemeResponsiveMobileComponents.md) |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobile.new(
  background_type: null,
  background_color: null,
  background_image_url: null,
  background_video_url: null,
  background_config: null,
  typography: null,
  max_width: null,
  components: null
)
```

