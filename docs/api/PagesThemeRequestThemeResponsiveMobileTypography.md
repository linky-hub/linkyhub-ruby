# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileTypography

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name_size** | **Integer** | Number in px, 14 to 72. | [optional] |
| **body_size** | **Integer** | Number in px, 12 to 22. | [optional] |
| **button_size** | **Integer** | Number in px, 12 to 22. | [optional] |
| **line_height** | **Float** | Number in × the font size (unitless), 1 to 2.2. | [optional] |
| **letter_spacing** | **Float** | Number in em, -0.05 to 0.3. | [optional] |
| **heading_size** | **Integer** | Block titles and section headings (h2, h3). Absent &#x3D; each one&#39;s built-in size. | [optional] |
| **bio_size** | **Integer** | Number in px, 11 to 24. | [optional] |
| **caption_size** | **Integer** | Image and media captions. | [optional] |
| **heading_weight** | **String** |  | [optional] |
| **heading_letter_spacing** | **Float** | Number in em, -0.05 to 0.3. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileTypography.new(
  name_size: null,
  body_size: null,
  button_size: null,
  line_height: null,
  letter_spacing: null,
  heading_size: null,
  bio_size: null,
  caption_size: null,
  heading_weight: null,
  heading_letter_spacing: null
)
```

