# LinkyHubApi::PagesThemeRequestThemeTypographyCustomFontsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **family** | **String** |  |  |
| **url** | **String** |  |  |
| **weight** | **Integer** | The weight this file is (100 to 900). Upload several files with the same family for regular, bold… Absent &#x3D; 400. | [optional] |
| **style** | **String** | Absent &#x3D; normal. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeTypographyCustomFontsInner.new(
  family: null,
  url: null,
  weight: null,
  style: null
)
```

