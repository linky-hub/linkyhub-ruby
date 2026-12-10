# LinkyHubApi::EventsCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **title** | **String** |  |  |
| **description** | **String** |  | [optional] |
| **slug** | **String** |  |  |
| **starts_at** | **Time** |  |  |
| **ends_at** | **Time** |  |  |
| **timezone** | **String** |  |  |
| **join_url** | **String** |  | [optional] |
| **replay_url** | **String** |  | [optional] |
| **capacity** | **Integer** |  | [optional] |
| **price_cents** | **Integer** |  | [optional] |
| **currency** | **String** |  | [optional] |
| **status** | **String** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::EventsCreateRequest.new(
  title: null,
  description: null,
  slug: null,
  starts_at: null,
  ends_at: null,
  timezone: null,
  join_url: null,
  replay_url: null,
  capacity: null,
  price_cents: null,
  currency: null,
  status: null
)
```

