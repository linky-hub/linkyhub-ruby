# LinkyHubApi::BlocksCreateRequestStyleSurfaceBorder

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **width** | **Integer** | Default 1. | [optional] |
| **style** | **String** | Default \&quot;solid\&quot;. | [optional] |
| **color** | **String** | Use a colour like #4f46e5, #4f46e580 (with transparency), rgb(79 70 229 / 50%), hsl(243 75% 59%), oklch(0.51 0.23 277) or a name like white. | [optional] |
| **gradient** | **Array&lt;String&gt;** | Gradient border colours (replaces color). | [optional] |
| **gradient_mask** | **Boolean** | Draw the gradient border as a masked ring, so a translucent fill shows what is behind the card, not the gradient. Default false. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::BlocksCreateRequestStyleSurfaceBorder.new(
  width: null,
  style: null,
  color: null,
  gradient: null,
  gradient_mask: null
)
```

