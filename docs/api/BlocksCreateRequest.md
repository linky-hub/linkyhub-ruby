# LinkyHubApi::BlocksCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | A block type, e.g. LINK, TEXT, PRODUCT. |  |
| **after_block_id** | **String** |  | [optional] |
| **settings** | **Object** | Checked against the block type’s schema. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::BlocksCreateRequest.new(
  type: null,
  after_block_id: null,
  settings: null
)
```

