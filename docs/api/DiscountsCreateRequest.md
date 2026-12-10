# LinkyHubApi::DiscountsCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **code** | **String** |  |  |
| **kind** | **String** |  |  |
| **value** | **Integer** | 1–100 for PERCENT; minor units for FIXED. |  |
| **currency** | **String** |  | [optional] |
| **max_redemptions** | **Integer** |  | [optional] |
| **max_per_buyer** | **Integer** |  | [optional] |
| **min_subtotal_cents** | **Integer** |  | [optional] |
| **starts_at** | **Time** |  | [optional] |
| **ends_at** | **Time** |  | [optional] |
| **product_ids** | **Array&lt;String&gt;** | Omitted: every product. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::DiscountsCreateRequest.new(
  code: null,
  kind: null,
  value: null,
  currency: null,
  max_redemptions: null,
  max_per_buyer: null,
  min_subtotal_cents: null,
  starts_at: null,
  ends_at: null,
  product_ids: null
)
```

