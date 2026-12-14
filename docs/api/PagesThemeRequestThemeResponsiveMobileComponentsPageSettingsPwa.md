# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsPwa

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enabled** | **Boolean** | Serve a web app manifest so the page can be added to a home screen with its own name and icon. Default true. | [optional] |
| **display** | **String** | How it opens from the home screen. Default browser. | [optional] |
| **short_name** | **String** | Name under the home-screen icon. Default the display name, clipped to 12. | [optional] |
| **maskable_padding** | **Integer** | Android adaptive icon: safe-zone inset in percent. Default 10. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsPwa.new(
  enabled: null,
  display: null,
  short_name: null,
  maskable_padding: null
)
```

