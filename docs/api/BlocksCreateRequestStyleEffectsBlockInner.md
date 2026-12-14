# LinkyHubApi::BlocksCreateRequestStyleEffectsBlockInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **kind** | **String** |  |  |
| **trigger** | **String** | Default depends on the kind (spin: hover, float: loop, blurIn: inView, spark: click). Pointer-follow kinds (tilt3d, magnet, spotlight) always follow the pointer. | [optional] |
| **duration** | **Integer** | ms; default depends on the kind. | [optional] |
| **delay** | **Integer** | ms | [optional] |
| **intensity** | **Float** | 1 is the default strength; for spin and flips it is the number of turns. | [optional] |
| **easing** | **String** |  | [optional] |
| **repeat** | **Integer** |  | [optional] |
| **direction** | **String** | reverse spins counter-clockwise. | [optional] |
| **color** | **String** | For glow, shine, beams, rings, sparks and text effects; default the theme accent. | [optional] |
| **emoji** | **String** | emoji kind: what bursts out; default 🎉. | [optional] |
| **separator** | **String** | rotatingWords: splits the text into the words that take turns; default ·. | [optional] |
| **swap** | **String** | rotatingWords: how each word comes in; default fade. | [optional] |
| **order** | **String** | rotatingWords: take turns in order or at random; default sequence. | [optional] |
| **pause_on_hover** | **Boolean** | rotatingWords: hold the current word while the pointer is over it; default false. | [optional] |
| **locale** | **String** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::BlocksCreateRequestStyleEffectsBlockInner.new(
  kind: null,
  trigger: null,
  duration: null,
  delay: null,
  intensity: null,
  easing: null,
  repeat: null,
  direction: null,
  color: null,
  emoji: null,
  separator: null,
  swap: null,
  order: null,
  pause_on_hover: null,
  locale: null
)
```

