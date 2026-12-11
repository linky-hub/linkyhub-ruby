# LinkyHubApi::MailConnectRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **channel** | **String** |  |  |
| **kind** | **String** | A provider kind from GET /mail/providers. |  |
| **values** | **Hash&lt;String, String&gt;** | The kind’s credentialFields; passed straight to the provider gateway and never stored. |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::MailConnectRequest.new(
  channel: null,
  kind: null,
  values: null
)
```

