# LinkyHubApi::PagesThemeRequestThemeMotion

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **level** | **String** | none turns every effect off; visitors who prefer reduced motion always get none. | [optional] |
| **reveal** | [**PagesThemeRequestThemeMotionReveal**](PagesThemeRequestThemeMotionReveal.md) |  | [optional] |
| **progress_bar** | **Boolean** | A thin bar at the top that fills as the visitor scrolls. | [optional] |
| **progress** | [**PagesThemeRequestThemeMotionProgress**](PagesThemeRequestThemeMotionProgress.md) |  | [optional] |
| **intro** | **String** | A skippable opening: the avatar (logo) or the display name, once per visit. | [optional] |
| **intro_skip** | **String** | The skip control: a themed pill button, a plain text link, or none (tapping anywhere or any key still skips). | [optional] |
| **intro_skip_label** | **String** |  | [optional] |
| **intro_skip_position** | **String** |  | [optional] |
| **intro_duration_ms** | **Integer** | How long the intro shows before fading out. | [optional] |
| **intro_repeat** | **String** | session: once per visit; always: on every page load. | [optional] |
| **intro_style** | [**PagesThemeRequestThemeMotionIntroStyle**](PagesThemeRequestThemeMotionIntroStyle.md) |  | [optional] |
| **cursor** | **String** | Desktop only; the system cursor stays usable. | [optional] |
| **cursor_emoji** | **String** |  | [optional] |
| **cursor_style** | [**PagesThemeRequestThemeMotionCursorStyle**](PagesThemeRequestThemeMotionCursorStyle.md) |  | [optional] |
| **cursor_trail** | **Boolean** | Fading dots behind the pointer; full level only. | [optional] |
| **trail** | [**PagesThemeRequestThemeMotionTrail**](PagesThemeRequestThemeMotionTrail.md) |  | [optional] |
| **effects** | **Boolean** | Global switch for effects (page defaults and every block style.effects); false turns them all off. | [optional] |
| **effects_preset** | **String** | A ready-made set of effects for the whole page (avatar, name, buttons, cards…). A block&#39;s own style.effects for a target wins there. | [optional] |
| **effects_defaults** | [**PagesThemeRequestThemeMotionEffectsDefaults**](PagesThemeRequestThemeMotionEffectsDefaults.md) |  | [optional] |
| **effects_intensity** | **Float** | Multiplies every effect&#39;s intensity; 0 turns them off. | [optional] |
| **effects_speed** | **Float** | Speeds every effect up (2 &#x3D; twice as fast) or down (0.5 &#x3D; half speed). | [optional] |
| **color_scheme_toggle** | **Boolean** | Legacy: same as scheme.toggle.enabled. | [optional] |
| **scheme** | [**PagesThemeRequestThemeMotionScheme**](PagesThemeRequestThemeMotionScheme.md) |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeMotion.new(
  level: null,
  reveal: null,
  progress_bar: null,
  progress: null,
  intro: null,
  intro_skip: null,
  intro_skip_label: null,
  intro_skip_position: null,
  intro_duration_ms: null,
  intro_repeat: null,
  intro_style: null,
  cursor: null,
  cursor_emoji: null,
  cursor_style: null,
  cursor_trail: null,
  trail: null,
  effects: null,
  effects_preset: null,
  effects_defaults: null,
  effects_intensity: null,
  effects_speed: null,
  color_scheme_toggle: null,
  scheme: null
)
```

