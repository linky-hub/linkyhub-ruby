# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsAutomations

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **welcome_email** | **Boolean** | Email new newsletter subscribers once they join. Default false. | [optional] |
| **welcome_subject** | **String** | Welcome email subject. {name} &#x3D; your name. Default “Welcome — thanks for subscribing to {name}”. | [optional] |
| **welcome_body** | **String** | Welcome email text. {name}, {page} (your page link). Default a short thank-you. | [optional] |
| **abandoned_checkout** | **Boolean** | Email buyers who started a checkout and did not pay. Default false. | [optional] |
| **abandoned_delay_minutes** | **Integer** | How long after the checkout started. Default 60. | [optional] |
| **abandoned_subject** | **String** | Reminder subject. {product}, {name}. Default “Still thinking about {product}?”. | [optional] |
| **abandoned_body** | **String** | Reminder text. {product}, {name}, {page}. Default a short nudge with the page link. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsAutomations.new(
  welcome_email: null,
  welcome_subject: null,
  welcome_body: null,
  abandoned_checkout: null,
  abandoned_delay_minutes: null,
  abandoned_subject: null,
  abandoned_body: null
)
```

