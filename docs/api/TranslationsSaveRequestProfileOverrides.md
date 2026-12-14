# LinkyHubApi::TranslationsSaveRequestProfileOverrides

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **display_name** | **String** |  | [optional] |
| **bio** | **String** |  | [optional] |
| **labels** | [**TranslationsSaveRequestProfileOverridesLabels**](TranslationsSaveRequestProfileOverridesLabels.md) |  | [optional] |
| **og_image_url** | **String** | This language’s own share image (http(s)). Unset &#x3D; the page’s. | [optional] |
| **og_image_alt** | **String** | This language’s share image alt text. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::TranslationsSaveRequestProfileOverrides.new(
  display_name: null,
  bio: null,
  labels: null,
  og_image_url: null,
  og_image_alt: null
)
```

