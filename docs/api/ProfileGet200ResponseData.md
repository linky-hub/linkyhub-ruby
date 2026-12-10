# LinkyHubApi::ProfileGet200ResponseData

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The creator’s id: the same as the access token’s sub. |  |
| **username** | **String** |  |  |
| **display_name** | **String** |  |  |
| **avatar_url** | **String** |  |  |
| **url** | **String** | Their public page. |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::ProfileGet200ResponseData.new(
  id: null,
  username: null,
  display_name: null,
  avatar_url: null,
  url: null
)
```

