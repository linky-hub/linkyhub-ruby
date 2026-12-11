# LinkyHubApi::BlocksUpdateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **settings** | **Object** | The full settings; checked against the block type’s schema. | [optional] |
| **hidden** | **Boolean** |  | [optional] |
| **style** | [**BlocksUpdateRequestStyle**](BlocksUpdateRequestStyle.md) |  | [optional] |
| **visible_from** | **Time** |  | [optional] |
| **visible_until** | **Time** |  | [optional] |
| **dry_run** | **Boolean** | Validate the settings only; changes nothing. | [optional] |
| **allow_empty** | **Boolean** | Allow emptying the type’s required content (see blocks.create). | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::BlocksUpdateRequest.new(
  settings: null,
  hidden: null,
  style: null,
  visible_from: null,
  visible_until: null,
  dry_run: null,
  allow_empty: null
)
```

