# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsPageNav

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enabled** | **Boolean** | Home page: show a menu of your extra pages. Default false. | [optional] |
| **position** | **String** | Home page: where the menu sits. Default under-header. | [optional] |
| **style** | **String** | Home page: how the menu looks. Default pills. | [optional] |
| **align** | **String** | Home page: menu alignment. Default center. | [optional] |
| **show_in_nav** | **Boolean** | Extra page: list it in the home page menu. Default true. | [optional] |
| **label** | **String** | Extra page: its name in the menu. Default its search title, else its address. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsPageNav.new(
  enabled: null,
  position: null,
  style: null,
  align: null,
  show_in_nav: null,
  label: null
)
```

