# LinkyHubApi::ThemesImportRequestDocument

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **format** | **Object** |  |  |
| **version** | **Object** |  |  |
| **name** | **String** |  | [optional] |
| **exported_at** | **Time** |  | [optional] |
| **theme** | [**PagesThemeRequestTheme**](PagesThemeRequestTheme.md) |  |  |
| **blocks** | [**Array&lt;ThemesImportRequestDocumentBlocksInner&gt;**](ThemesImportRequestDocumentBlocksInner.md) |  | [optional] |
| **translations** | [**Array&lt;DraftsSaveRequestTranslationsInner&gt;**](DraftsSaveRequestTranslationsInner.md) | Name, bio and SEO per language; block text travels on each block’s locales. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::ThemesImportRequestDocument.new(
  format: null,
  version: null,
  name: null,
  exported_at: null,
  theme: null,
  blocks: null,
  translations: null
)
```

