# LinkyHubApi::ProfileGet200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **data** | [**ProfileGet200ResponseData**](ProfileGet200ResponseData.md) |  |  |
| **id** | **String** | The creator’s id: the same as the access token’s sub. |  |
| **username** | **String** |  |  |
| **display_name** | **String** |  |  |
| **avatar_url** | **String** |  |  |
| **url** | **String** | Their public page. |  |
| **bio** | **String** |  |  |
| **public_url** | **String** | Deprecated: use data.url. |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::ProfileGet200Response.new(
  data: null,
  id: null,
  username: null,
  display_name: null,
  avatar_url: null,
  url: null,
  bio: null,
  public_url: null
)
```

