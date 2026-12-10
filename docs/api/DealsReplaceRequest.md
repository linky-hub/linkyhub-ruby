# LinkyHubApi::DealsReplaceRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **brand_name** | **String** |  |  |
| **contact_name** | **String** |  | [optional] |
| **contact_email** | **String** |  | [optional] |
| **brand_url** | **String** |  | [optional] |
| **value_cents** | **Integer** |  | [optional] |
| **currency** | **String** |  | [optional] |
| **deliverables** | **Array&lt;String&gt;** | One entry per deliverable. | [optional] |
| **due_at** | **Time** |  | [optional] |
| **stage** | **String** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::DealsReplaceRequest.new(
  brand_name: null,
  contact_name: null,
  contact_email: null,
  brand_url: null,
  value_cents: null,
  currency: null,
  deliverables: null,
  due_at: null,
  stage: null
)
```

