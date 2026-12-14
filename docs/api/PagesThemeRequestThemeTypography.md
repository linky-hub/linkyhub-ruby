# LinkyHubApi::PagesThemeRequestThemeTypography

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **heading_font** | **String** |  | [optional] |
| **button_font** | **String** |  | [optional] |
| **name_size** | **Integer** | Number in px, 14 to 72. | [optional] |
| **body_size** | **Integer** | Number in px, 12 to 22. | [optional] |
| **button_size** | **Integer** | Number in px, 12 to 22. | [optional] |
| **heading_size** | **Integer** | Block titles and section headings (h2, h3). Absent &#x3D; each one&#39;s built-in size. | [optional] |
| **bio_size** | **Integer** | Number in px, 11 to 24. | [optional] |
| **caption_size** | **Integer** | Image and media captions. | [optional] |
| **heading_weight** | **String** |  | [optional] |
| **body_weight** | **String** |  | [optional] |
| **name_weight** | **String** |  | [optional] |
| **button_weight** | **String** | Link buttons. | [optional] |
| **name_case** | **String** |  | [optional] |
| **heading_case** | **String** |  | [optional] |
| **text_wrap** | **String** | balance evens out heading lines; pretty avoids a lone last word in paragraphs. Absent &#x3D; auto. | [optional] |
| **line_height** | **Float** | Number in × the font size (unitless), 1 to 2.2. | [optional] |
| **letter_spacing** | **Float** | Number in em, -0.05 to 0.3. | [optional] |
| **heading_letter_spacing** | **Float** | Number in em, -0.05 to 0.3. | [optional] |
| **custom_fonts** | [**Array&lt;PagesThemeRequestThemeTypographyCustomFontsInner&gt;**](PagesThemeRequestThemeTypographyCustomFontsInner.md) | Uploaded fonts; several files may share a family (one per weight/style). | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeTypography.new(
  heading_font: null,
  button_font: null,
  name_size: null,
  body_size: null,
  button_size: null,
  heading_size: null,
  bio_size: null,
  caption_size: null,
  heading_weight: null,
  body_weight: null,
  name_weight: null,
  button_weight: null,
  name_case: null,
  heading_case: null,
  text_wrap: null,
  line_height: null,
  letter_spacing: null,
  heading_letter_spacing: null,
  custom_fonts: null
)
```

