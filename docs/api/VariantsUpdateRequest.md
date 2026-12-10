# LinkyHubApi::VariantsUpdateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** | Shown to buyers, e.g. \&quot;Large / Blue\&quot;. | [optional] |
| **sku** | **String** |  | [optional] |
| **price_cents** | **Integer** | Null or omitted: the product price. | [optional] |
| **compare_at_cents** | **Integer** |  | [optional] |
| **inventory** | **Integer** | Null or omitted: untracked. | [optional] |
| **is_active** | **Boolean** |  | [optional] |
| **position** | **Integer** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::VariantsUpdateRequest.new(
  name: null,
  sku: null,
  price_cents: null,
  compare_at_cents: null,
  inventory: null,
  is_active: null,
  position: null
)
```

