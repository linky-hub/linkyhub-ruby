# LinkyHubApi::DraftsSaveRequestSeo

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **title** | **String** |  | [optional] |
| **description** | **String** |  | [optional] |
| **image** | **String** | Share image (og:image); null falls back to the generated card. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::DraftsSaveRequestSeo.new(
  title: null,
  description: null,
  image: null
)
```

