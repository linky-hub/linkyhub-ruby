# LinkyHubApi::WebhookOrderPaidRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Also the webhook-id header; the same on every retry. |  |
| **type** | **Object** |  |  |
| **timestamp** | **Float** |  | [optional] |
| **creator** | [**WebhookOrderPaidRequestCreator**](WebhookOrderPaidRequestCreator.md) |  |  |
| **data** | **Object** |  |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::WebhookOrderPaidRequest.new(
  id: null,
  type: null,
  timestamp: null,
  creator: null,
  data: null
)
```

