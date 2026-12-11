# LinkyHubApi::BlocksCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | A block type, e.g. LINK, TEXT, PRODUCT. |  |
| **after_block_id** | **String** |  | [optional] |
| **settings** | **Object** | Checked against the block type’s schema. | [optional] |
| **style** | [**BlocksCreateRequestStyle**](BlocksCreateRequestStyle.md) |  | [optional] |
| **dry_run** | **Boolean** | Validate only: returns the settings as they would be saved, and creates nothing. | [optional] |
| **allow_empty** | **Boolean** | Allow a block whose required content (e.g. SOCIAL items, GALLERY images) is empty. Off by default: such blocks render nothing. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::BlocksCreateRequest.new(
  type: null,
  after_block_id: null,
  settings: null,
  style: null,
  dry_run: null,
  allow_empty: null
)
```

