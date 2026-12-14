# LinkyHubApi::PixelsSetRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pixel_id** | **String** |  |  |
| **extra** | **Hash&lt;String, String&gt;** | Provider fields (see pixels.list &#x60;fields&#x60;) and &#x60;category&#x60;: analytics | marketing. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PixelsSetRequest.new(
  pixel_id: null,
  extra: null
)
```

