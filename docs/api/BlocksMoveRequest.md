# LinkyHubApi::BlocksMoveRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **before_id** | **String** | The block that should come before it (null: first). | [optional] |
| **after_id** | **String** | The block that should come after it (null: last). | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::BlocksMoveRequest.new(
  before_id: null,
  after_id: null
)
```

