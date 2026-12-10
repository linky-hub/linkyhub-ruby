# LinkyHubApi::MediaKitUpdateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **headline** | **String** |  | [optional] |
| **bio** | **String** |  | [optional] |
| **audience_note** | **String** |  | [optional] |
| **rate_card** | **String** |  | [optional] |
| **contact_email** | **String** | An email, or empty. | [optional] |
| **show_views** | **Boolean** |  |  |
| **show_clicks** | **Boolean** |  |  |
| **show_countries** | **Boolean** |  |  |
| **show_devices** | **Boolean** |  |  |
| **show_top_links** | **Boolean** |  |  |
| **show_subscriber_count** | **Boolean** |  |  |
| **is_published** | **Boolean** |  |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::MediaKitUpdateRequest.new(
  headline: null,
  bio: null,
  audience_note: null,
  rate_card: null,
  contact_email: null,
  show_views: null,
  show_clicks: null,
  show_countries: null,
  show_devices: null,
  show_top_links: null,
  show_subscriber_count: null,
  is_published: null
)
```

