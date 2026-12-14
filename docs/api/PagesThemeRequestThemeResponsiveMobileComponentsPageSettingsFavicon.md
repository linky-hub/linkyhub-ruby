# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsFavicon

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **source** | **String** | Tab and home-screen icon. Default avatar. | [optional] |
| **url** | **String** | upload: the icon image. | [optional] |
| **emoji** | **String** | emoji: the emoji. | [optional] |
| **shape** | **String** | emoji/initial: tile shape. Default square. | [optional] |
| **background** | **String** | emoji/initial: tile colour. Default the page accent. | [optional] |
| **apple_background** | **String** | Home-screen / share-sheet PNG icon: colour behind transparent areas (iOS paints them black). Default the page background. | [optional] |
| **apple_padding** | **Integer** | Home-screen PNG icon: inset in percent. Default 0. | [optional] |
| **fallback** | **String** | No avatar: the Linky Hub icon (platform) or an initial tile in the accent colour. Default platform. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsFavicon.new(
  source: null,
  url: null,
  emoji: null,
  shape: null,
  background: null,
  apple_background: null,
  apple_padding: null,
  fallback: null
)
```

