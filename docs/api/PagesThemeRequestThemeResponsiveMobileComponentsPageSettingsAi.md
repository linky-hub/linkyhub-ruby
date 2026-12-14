# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsAi

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **auto_alt** | **Boolean** | Write alt text with the creator’s own AI key when an image is added. Default false. | [optional] |
| **auto_alt_overwrite** | **Boolean** | Auto alt text replaces alt text already written. Default false. | [optional] |
| **seo_suggest** | **Boolean** | Offer “Draft with AI” for the search title and description when an AI key is connected. Default true. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsAi.new(
  auto_alt: null,
  auto_alt_overwrite: null,
  seo_suggest: null
)
```

