# LinkyHubApi::PagesThemeRequestThemeMotionScheme

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **default** | **String** | What a first-time visitor sees; system follows their device. | [optional] |
| **toggle** | [**PagesThemeRequestThemeMotionSchemeToggle**](PagesThemeRequestThemeMotionSchemeToggle.md) |  | [optional] |
| **remember** | **String** | How long the visitor&#39;s choice is kept on their device. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeMotionScheme.new(
  default: null,
  toggle: null,
  remember: null
)
```

