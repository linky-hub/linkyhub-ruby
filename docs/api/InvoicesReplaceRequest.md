# LinkyHubApi::InvoicesReplaceRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **client_name** | **String** |  |  |
| **client_email** | **String** |  |  |
| **client_address** | **String** |  | [optional] |
| **line_items** | [**Array&lt;InvoicesReplaceRequestLineItemsInner&gt;**](InvoicesReplaceRequestLineItemsInner.md) |  |  |
| **currency** | **String** |  | [optional] |
| **tax_basis_points** | **Integer** | 20% is 2000. | [optional] |
| **notes** | **String** |  | [optional] |
| **due_at** | **Time** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::InvoicesReplaceRequest.new(
  client_name: null,
  client_email: null,
  client_address: null,
  line_items: null,
  currency: null,
  tax_basis_points: null,
  notes: null,
  due_at: null
)
```

