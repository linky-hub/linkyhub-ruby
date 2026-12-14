# LinkyHubApi::Health200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  |  |
| **api_version** | **String** |  | [optional] |
| **uptime_seconds** | **Float** |  | [optional] |
| **checks** | **Object** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::Health200Response.new(
  status: null,
  api_version: null,
  uptime_seconds: null,
  checks: null
)
```

