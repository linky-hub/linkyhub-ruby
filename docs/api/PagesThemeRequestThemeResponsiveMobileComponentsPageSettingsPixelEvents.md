# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsPixelEvents

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_view** | **Boolean** | Send the page-view event. Default true. | [optional] |
| **link_click** | **Boolean** | Send a conversion event when a visitor opens a link. Default false. | [optional] |
| **link_click_event** | **String** | Which standard event a link click sends (mapped to each provider’s name). Default ViewContent. | [optional] |
| **email_signup** | **Boolean** | Send a Lead event when a visitor signs up to the newsletter. Default false. | [optional] |
| **checkout** | **Boolean** | Send an InitiateCheckout event when a visitor starts a checkout. Default false. | [optional] |
| **purchase** | **Boolean** | Send a Purchase event (value and currency) from the order page once a payment completes. Default false. | [optional] |
| **server_side** | **Boolean** | Also send Lead and Purchase from the server (Meta CAPI, TikTok Events API, GA4 Measurement Protocol, Pinterest, Snap, Reddit) for pixels with a server token, only with marketing consent; deduplicated by event id. Default false. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsPixelEvents.new(
  page_view: null,
  link_click: null,
  link_click_event: null,
  email_signup: null,
  checkout: null,
  purchase: null,
  server_side: null
)
```

