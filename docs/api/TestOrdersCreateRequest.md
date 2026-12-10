# LinkyHubApi::TestOrdersCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **product_id** | **String** | The product id. |  |
| **variant_id** | **String** | Required when the product has variants. | [optional] |
| **buyer** | [**TestOrdersCreateRequestBuyer**](TestOrdersCreateRequestBuyer.md) |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::TestOrdersCreateRequest.new(
  product_id: null,
  variant_id: null,
  buyer: null
)
```

