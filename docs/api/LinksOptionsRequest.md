# LinkyHubApi::LinksOptionsRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **expired_url** | **String** |  | [optional] |
| **rules** | [**LinksOptionsRequestRules**](LinksOptionsRequestRules.md) |  | [optional] |
| **password** | **String** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::LinksOptionsRequest.new(
  expired_url: null,
  rules: null,
  password: null
)
```

