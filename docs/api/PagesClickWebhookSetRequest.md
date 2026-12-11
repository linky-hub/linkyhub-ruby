# LinkyHubApi::PagesClickWebhookSetRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **url** | **String** | Public https URL, or null to remove. |  |
| **secret** | **String** | Omit to keep the current one (or generate one for a new webhook). | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesClickWebhookSetRequest.new(
  url: null,
  secret: null
)
```

