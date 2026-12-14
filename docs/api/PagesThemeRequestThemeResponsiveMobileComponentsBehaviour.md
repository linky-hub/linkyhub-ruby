# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsBehaviour

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **smooth_scroll** | **String** | Smooth scrolling to sections (never under reduced motion) | [optional] |
| **anchor_offset** | **Integer** | Space kept above a section jumped to (clears sticky bars) (px, 0 to 200) | [optional] |
| **scroll_snap** | **String** | Snap the page to blocks while scrolling | [optional] |
| **snap_align** | **String** | Blocks snap to | [optional] |
| **accordion_exclusive** | **String** | Opening a folder link closes the others | [optional] |
| **in_app_browser_escape** | **String** | Instagram/TikTok in-app browser: prompt to open in the real browser | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsBehaviour.new(
  smooth_scroll: null,
  anchor_offset: null,
  scroll_snap: null,
  snap_align: null,
  accordion_exclusive: null,
  in_app_browser_escape: null
)
```

