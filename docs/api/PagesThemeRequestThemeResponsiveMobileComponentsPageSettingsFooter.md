# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsFooter

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **align** | **String** | Default start. | [optional] |
| **spacing** | **Integer** | Space above the footer in px. Default 56. | [optional] |
| **opacity** | **Float** | Footer opacity at full dimming, 0–1. Default 0.5. | [optional] |
| **links** | [**Array&lt;PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsFooterLinksInner&gt;**](PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsFooterLinksInner.md) | Extra links (imprint, privacy). The Report link always stays. Extra line of text: the footerText label. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsFooter.new(
  align: null,
  spacing: null,
  opacity: null,
  links: null
)
```

