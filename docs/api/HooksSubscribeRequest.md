# LinkyHubApi::HooksSubscribeRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **url** | **String** |  |  |
| **events** | **Array&lt;String&gt;** |  |  |
| **source** | **String** | Who subscribed, e.g. zapier. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::HooksSubscribeRequest.new(
  url: null,
  events: null,
  source: null
)
```

