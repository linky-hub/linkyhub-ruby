# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsLanguageSwitcher

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **position** | **String** | Default bottom. top: above the header; under-header: between header and blocks; top-right: pinned corner. | [optional] |
| **style** | **String** | Default pills. | [optional] |
| **align** | **String** | Horizontal alignment. auto: in the page flow it follows the profile header (centred by default); pinned (top-right, floating) it stays in the right corner. Default auto. | [optional] |
| **label** | **String** | How languages are named. Default native (Deutsch). | [optional] |
| **auto_detect** | **String** | Match the visitor’s browser language: off, suggest it in a bar, or redirect on the first visit. Default off. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsLanguageSwitcher.new(
  position: null,
  style: null,
  align: null,
  label: null,
  auto_detect: null
)
```

