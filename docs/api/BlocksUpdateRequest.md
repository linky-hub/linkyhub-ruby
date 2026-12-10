# LinkyHubApi::BlocksUpdateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **settings** | **Object** | The full settings; checked against the block type’s schema. | [optional] |
| **hidden** | **Boolean** |  | [optional] |
| **visible_from** | **Time** |  | [optional] |
| **visible_until** | **Time** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::BlocksUpdateRequest.new(
  settings: null,
  hidden: null,
  visible_from: null,
  visible_until: null
)
```

