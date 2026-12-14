# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsAccessibility

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **reduced_motion** | **String** | respect: page effects stop for visitors who ask for reduced motion. essentialOnly: for them, every animation and movement on the page stops too, keeping only colour and opacity changes. Default respect. | [optional] |
| **show_motion_toggle** | **Boolean** | A visible pause-motion switch for visitors. Default false. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsAccessibility.new(
  reduced_motion: null,
  show_motion_toggle: null
)
```

