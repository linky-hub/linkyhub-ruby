# LinkyHubApi::PagesThemeRequestThemeMotion

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **level** | **String** | none turns every effect off; visitors who prefer reduced motion always get none. | [optional] |
| **reveal** | **Boolean** | Blocks fade in as they scroll into view. | [optional] |
| **progress_bar** | **Boolean** | A thin bar at the top that fills as the visitor scrolls. | [optional] |
| **intro** | **String** | A skippable opening: the avatar (logo) or the display name, once per visit. | [optional] |
| **intro_skip** | **String** | The skip control: a themed pill button, a plain text link, or none (tapping anywhere or any key still skips). | [optional] |
| **intro_skip_label** | **String** |  | [optional] |
| **intro_skip_position** | **String** |  | [optional] |
| **intro_duration_ms** | **Integer** | How long the intro shows before fading out. | [optional] |
| **intro_repeat** | **String** | session: once per visit; always: on every page load. | [optional] |
| **cursor** | **String** | Desktop only; the system cursor stays usable. | [optional] |
| **cursor_emoji** | **String** |  | [optional] |
| **cursor_trail** | **Boolean** | Fading dots behind the pointer; full level only. | [optional] |
| **color_scheme_toggle** | **Boolean** | Shows a light/dark switch that sets data-lh-scheme on the page. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeMotion.new(
  level: null,
  reveal: null,
  progress_bar: null,
  intro: null,
  intro_skip: null,
  intro_skip_label: null,
  intro_skip_position: null,
  intro_duration_ms: null,
  intro_repeat: null,
  cursor: null,
  cursor_emoji: null,
  cursor_trail: null,
  color_scheme_toggle: null
)
```

