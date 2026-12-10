# LinkyHubApi::OrdersFulfilRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **tracking_number** | **String** |  | [optional] |
| **carrier** | **String** | e.g. \&quot;USPS\&quot;, \&quot;Royal Mail\&quot;. | [optional] |
| **tracking_url** | **String** |  | [optional] |
| **notify_buyer** | **Boolean** | Email the buyer that it shipped, with the tracking. Never sent for a test order. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::OrdersFulfilRequest.new(
  tracking_number: null,
  carrier: null,
  tracking_url: null,
  notify_buyer: null
)
```

