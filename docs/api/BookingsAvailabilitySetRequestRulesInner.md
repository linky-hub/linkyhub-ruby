# LinkyHubApi::BookingsAvailabilitySetRequestRulesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **day_of_week** | **Integer** |  |  |
| **start_minute** | **Integer** |  |  |
| **end_minute** | **Integer** |  |  |
| **slot_minutes** | **Integer** |  |  |
| **buffer_minutes** | **Integer** |  |  |
| **timezone** | **String** |  |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::BookingsAvailabilitySetRequestRulesInner.new(
  day_of_week: null,
  start_minute: null,
  end_minute: null,
  slot_minutes: null,
  buffer_minutes: null,
  timezone: null
)
```

