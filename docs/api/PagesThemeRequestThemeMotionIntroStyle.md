# LinkyHubApi::PagesThemeRequestThemeMotionIntroStyle

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **background** | **String** | Default: the page background. | [optional] |
| **logo_size** | **Integer** | px, 48 to 240 | [optional] |
| **logo_shape** | **String** |  | [optional] |
| **name_size** | **Integer** | px, 18 to 96 | [optional] |
| **entrance** | **String** |  | [optional] |
| **exit** | **String** |  | [optional] |
| **exit_ms** | **Integer** | ms, 150 to 1500 | [optional] |
| **tagline** | **String** | A line under the logo or name. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeMotionIntroStyle.new(
  background: null,
  logo_size: null,
  logo_shape: null,
  name_size: null,
  entrance: null,
  exit: null,
  exit_ms: null,
  tagline: null
)
```

