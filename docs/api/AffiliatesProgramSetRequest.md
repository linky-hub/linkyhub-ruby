# LinkyHubApi::AffiliatesProgramSetRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **commission_percent** | **Integer** |  |  |
| **cookie_days** | **Integer** | How long a click keeps counting. |  |
| **requires_approval** | **Boolean** | Approve each affiliate yourself, rather than anyone who applies. |  |
| **terms** | **String** |  | [optional] |
| **is_active** | **Boolean** |  |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::AffiliatesProgramSetRequest.new(
  commission_percent: null,
  cookie_days: null,
  requires_approval: null,
  terms: null,
  is_active: null
)
```

