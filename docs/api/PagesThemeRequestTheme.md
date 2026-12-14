# LinkyHubApi::PagesThemeRequestTheme

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **background_color** | **String** | Use a colour like #4f46e5, #4f46e580 (with transparency), rgb(79 70 229 / 50%), hsl(243 75% 59%), oklch(0.51 0.23 277) or a name like white. |  |
| **text_color** | **String** | Use a colour like #4f46e5, #4f46e580 (with transparency), rgb(79 70 229 / 50%), hsl(243 75% 59%), oklch(0.51 0.23 277) or a name like white. |  |
| **button_color** | **String** | Use a colour like #4f46e5, #4f46e580 (with transparency), rgb(79 70 229 / 50%), hsl(243 75% 59%), oklch(0.51 0.23 277) or a name like white. |  |
| **accent_color** | **String** | Use a colour like #4f46e5, #4f46e580 (with transparency), rgb(79 70 229 / 50%), hsl(243 75% 59%), oklch(0.51 0.23 277) or a name like white. |  |
| **secondary_color** | **String** | Use a colour like #4f46e5, #4f46e580 (with transparency), rgb(79 70 229 / 50%), hsl(243 75% 59%), oklch(0.51 0.23 277) or a name like white. |  |
| **font_family** | **String** |  |  |
| **font_source** | **String** |  |  |
| **typography** | [**PagesThemeRequestThemeTypography**](PagesThemeRequestThemeTypography.md) |  | [optional] |
| **layout** | **String** |  |  |
| **button_style** | **String** |  |  |
| **button_radius** | **Integer** |  |  |
| **background_type** | **String** |  |  |
| **background_image_url** | **String** |  | [optional] |
| **background_video_url** | **String** |  | [optional] |
| **background_config** | **Object** |  | [optional] |
| **motion** | [**PagesThemeRequestThemeMotion**](PagesThemeRequestThemeMotion.md) |  | [optional] |
| **responsive** | [**PagesThemeRequestThemeResponsive**](PagesThemeRequestThemeResponsive.md) |  | [optional] |
| **components** | [**PagesThemeRequestThemeComponents**](PagesThemeRequestThemeComponents.md) |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestTheme.new(
  background_color: null,
  text_color: null,
  button_color: null,
  accent_color: null,
  secondary_color: null,
  font_family: null,
  font_source: null,
  typography: null,
  layout: null,
  button_style: null,
  button_radius: null,
  background_type: null,
  background_image_url: null,
  background_video_url: null,
  background_config: null,
  motion: null,
  responsive: null,
  components: null
)
```

