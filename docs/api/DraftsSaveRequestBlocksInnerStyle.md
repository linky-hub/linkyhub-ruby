# LinkyHubApi::DraftsSaveRequestBlocksInnerStyle

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **text_color** | **String** |  | [optional] |
| **background_color** | **String** | Fills the block wrapper. | [optional] |
| **button_color** | **String** | Overrides the theme button colour inside this block. | [optional] |
| **accent_color** | **String** |  | [optional] |
| **border_color** | **String** |  | [optional] |
| **radius** | **Integer** | Corner radius in px, for the wrapper and the buttons in it. | [optional] |
| **padding** | **Integer** | Inner padding in px. | [optional] |
| **font_family** | **String** |  | [optional] |
| **align** | **String** | Content alignment; overrides the theme default (components.spacing.align). | [optional] |
| **animation** | **String** |  | [optional] |
| **device** | **String** | Show the block only on this device (CSS, breakpoint 768px). Absent &#x3D; both. | [optional] |
| **responsive** | [**BlocksCreateRequestStyleResponsive**](BlocksCreateRequestStyleResponsive.md) |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::DraftsSaveRequestBlocksInnerStyle.new(
  text_color: null,
  background_color: null,
  button_color: null,
  accent_color: null,
  border_color: null,
  radius: null,
  padding: null,
  font_family: null,
  align: null,
  animation: null,
  device: null,
  responsive: null
)
```

