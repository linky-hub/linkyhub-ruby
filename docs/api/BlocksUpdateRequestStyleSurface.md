# LinkyHubApi::BlocksUpdateRequestStyleSurface

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **preset** | **String** | Named starting point; the other keys override it. | [optional] |
| **fill** | **String** | none | solid (color) | gradient | image | glass | tint (accent/secondary wash). | [optional] |
| **color** | **String** | Solid fill colour. | [optional] |
| **gradient** | [**BlocksCreateRequestStyleSurfaceGradient**](BlocksCreateRequestStyleSurfaceGradient.md) |  | [optional] |
| **image** | [**BlocksCreateRequestStyleSurfaceImage**](BlocksCreateRequestStyleSurfaceImage.md) |  | [optional] |
| **glass** | [**BlocksCreateRequestStyleSurfaceGlass**](BlocksCreateRequestStyleSurfaceGlass.md) |  | [optional] |
| **tint** | [**BlocksCreateRequestStyleSurfaceTint**](BlocksCreateRequestStyleSurfaceTint.md) |  | [optional] |
| **border** | [**BlocksUpdateRequestStyleSurfaceBorder**](BlocksUpdateRequestStyleSurfaceBorder.md) |  | [optional] |
| **shadow** | [**BlocksCreateRequestStyleSurfaceShadow**](BlocksCreateRequestStyleSurfaceShadow.md) |  | [optional] |
| **padding** | **String** | Density. | [optional] |
| **radius** | **Integer** | Corner radius in px (sets the card shape token). | [optional] |
| **text** | **String** | Use a colour like #4f46e5, #4f46e580 (with transparency), rgb(79 70 229 / 50%), hsl(243 75% 59%), oklch(0.51 0.23 277) or a name like white. | [optional] |
| **hover** | **String** |  | [optional] |
| **hover_ms** | **Integer** | Hover transition in ms (off under reduced motion). | [optional] |
| **accent** | **String** | Accent for this surface: icon tile, accent borders, glow. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::BlocksUpdateRequestStyleSurface.new(
  preset: null,
  fill: null,
  color: null,
  gradient: null,
  image: null,
  glass: null,
  tint: null,
  border: null,
  shadow: null,
  padding: null,
  radius: null,
  text: null,
  hover: null,
  hover_ms: null,
  accent: null
)
```

