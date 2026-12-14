# LinkyHubApi::PagesThemeRequestThemeMotionRevealAnyOf

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **style** | **String** | How blocks enter: fade, slide from a side (up &#x3D; rises into place), zoom or blur. | [optional] |
| **distance_px** | **Integer** | Slide distance in px, 0 to 120. Default by level: 10 (subtle), 28 (full). | [optional] |
| **duration_ms** | **Integer** | In ms, 100 to 2000. Default by level: 380 (subtle), 650 (full). | [optional] |
| **easing** | **String** |  | [optional] |
| **stagger_ms** | **Integer** | Delay between blocks that enter together, ms. | [optional] |
| **threshold_pct** | **Integer** | How far (% of the screen height) a block must be inside the view before it enters. | [optional] |
| **once** | **Boolean** | false: blocks hide again when scrolled out and re-enter. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeMotionRevealAnyOf.new(
  style: null,
  distance_px: null,
  duration_ms: null,
  easing: null,
  stagger_ms: null,
  threshold_pct: null,
  once: null
)
```

