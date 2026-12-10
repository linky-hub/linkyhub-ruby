# LinkyHubApi::OrdersRefundRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **amount_cents** | **Integer** | Omitted: everything not yet refunded. | [optional] |
| **reason** | **String** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::OrdersRefundRequest.new(
  amount_cents: null,
  reason: null
)
```

