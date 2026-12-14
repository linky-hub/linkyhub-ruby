# LinkyHubApi::BlocksCreateRequestStyleAnimationOptions

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **duration_ms** | **Integer** | In ms, 100 to 10000. Default per animation (entrances 500-600, loops 2000-2800). | [optional] |
| **delay_ms** | **Integer** | In ms before it starts, 0 to 10000. Default 0. | [optional] |
| **repeat** | **Integer** |  | [optional] |
| **intensity** | **Float** | Distance/size multiplier, 0.25 to 3. Default 1. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::BlocksCreateRequestStyleAnimationOptions.new(
  duration_ms: null,
  delay_ms: null,
  repeat: null,
  intensity: null
)
```

