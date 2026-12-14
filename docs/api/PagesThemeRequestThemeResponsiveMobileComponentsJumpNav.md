# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsJumpNav

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **min_sections** | **String** | Jump menu: sections needed before it shows | [optional] |
| **style** | **String** | Jump menu style | [optional] |
| **sticky** | **String** | Jump menu stays on screen while scrolling | [optional] |
| **active_highlight** | **String** | Jump menu highlights the section in view | [optional] |
| **overflow_mobile** | **String** | Jump menu on phones (default scroll) | [optional] |
| **overflow_desktop** | **String** | Jump menu on desktop (default wrap) | [optional] |
| **align** | **String** | Jump menu alignment (default centre on desktop) | [optional] |
| **sticky_offset** | **Integer** | Jump menu: distance from the top while sticky (px, 0 to 160) | [optional] |
| **sticky_background** | **String** | Jump menu: background while sticky | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsJumpNav.new(
  min_sections: null,
  style: null,
  sticky: null,
  active_highlight: null,
  overflow_mobile: null,
  overflow_desktop: null,
  align: null,
  sticky_offset: null,
  sticky_background: null
)
```

