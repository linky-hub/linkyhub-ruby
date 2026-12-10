# LinkyHubApi::InvoicesCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **client_name** | **String** |  |  |
| **client_email** | **String** |  |  |
| **description** | **String** |  |  |
| **amount_cents** | **Integer** |  |  |
| **currency** | **String** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::InvoicesCreateRequest.new(
  client_name: null,
  client_email: null,
  description: null,
  amount_cents: null,
  currency: null
)
```

