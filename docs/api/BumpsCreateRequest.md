# LinkyHubApi::BumpsCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **product_id** | **String** | The product id. |  |
| **headline** | **String** |  |  |
| **description** | **String** |  | [optional] |
| **discount_percent** | **Integer** |  |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::BumpsCreateRequest.new(
  product_id: null,
  headline: null,
  description: null,
  discount_percent: null
)
```

