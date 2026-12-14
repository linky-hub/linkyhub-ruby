# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsCommerce

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **money_locale** | **String** | Price number style (locale) | [optional] |
| **money_display** | **String** | Currency shown as | [optional] |
| **money_decimals** | **String** | Cents in prices | [optional] |
| **chip_selected** | **String** | Selected amount chip | [optional] |
| **stepper_shape** | **String** | Stepper (- / +) buttons | [optional] |
| **week_start** | **String** | Calendar week starts on | [optional] |
| **clock** | **String** | Times as | [optional] |
| **order_theme** | **String** | Order and member pages look | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsCommerce.new(
  money_locale: null,
  money_display: null,
  money_decimals: null,
  chip_selected: null,
  stepper_shape: null,
  week_start: null,
  clock: null,
  order_theme: null
)
```

