# LinkyHubApi::BlocksCreateRequestStyleSurfaceGradient

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | Default \&quot;linear\&quot;. | [optional] |
| **angle** | **Integer** | Default 135. | [optional] |
| **stops** | [**Array&lt;BlocksCreateRequestStyleSurfaceGradientStopsInner&gt;**](BlocksCreateRequestStyleSurfaceGradientStopsInner.md) | 2–4 colours; positions in % (spread evenly when absent). |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::BlocksCreateRequestStyleSurfaceGradient.new(
  type: null,
  angle: null,
  stops: null
)
```

