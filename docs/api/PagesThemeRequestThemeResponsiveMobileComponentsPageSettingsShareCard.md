# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsShareCard

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **layout** | **String** | Card layout. Default left (avatar beside the name). | [optional] |
| **avatar_shape** | **String** | Default circle. | [optional] |
| **show_avatar** | **Boolean** | Default true. | [optional] |
| **show_tagline** | **Boolean** | Default true. | [optional] |
| **tagline** | **String** | Line under the name. Default: first line of the bio. | [optional] |
| **title_size** | **Integer** | Name size in px. Default 68. | [optional] |
| **overlay** | **Float** | Darkening over the background, 0–1. Default 0. | [optional] |
| **custom_image** | **String** | An uploaded share image (Page.ogImageUrl): normalize re-renders it as a 1200×630 PNG so WhatsApp, LinkedIn and iMessage accept it; direct links the upload as is. Default normalize. | [optional] |
| **image_fit** | **String** | normalize: crop to fill (cover) or fit inside on the page background (contain). Default cover. | [optional] |
| **focal_x** | **Integer** | Horizontal focal point (%) kept when a picture is cropped to fill (uploaded share image, background, cover). Default 50. | [optional] |
| **focal_y** | **Integer** | Vertical focal point (%). Default 50. | [optional] |
| **template** | **String** | classic: avatar and name; cover: the background or avatar full bleed with the name over it; miniPage: a phone-style list of the first links; featured: the first product or link image beside the name. Default classic. | [optional] |
| **buttons** | **Integer** | Link pills drawn on the card (miniPage defaults to 3, others 0). | [optional] |
| **tagline_lines** | **Integer** | Tagline lines before an ellipsis. Unset &#x3D; no limit. | [optional] |
| **safe_area** | **Integer** | Padding (px) around the content. Default 80. | [optional] |
| **square_safe** | **Boolean** | Keep content inside the central 630×630 so square crops (WhatsApp, iMessage) show all of it. Default false. | [optional] |
| **square_variant** | **Boolean** | Also link a 1200×1200 square image (first for the small X card). Default false. | [optional] |
| **block_pages** | **String** | Share links per block (/{username}/s/{blockId}) with their own preview card. Default off. | [optional] |
| **show_price** | **Boolean** | Block share cards show the product price. Default true. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsShareCard.new(
  layout: null,
  avatar_shape: null,
  show_avatar: null,
  show_tagline: null,
  tagline: null,
  title_size: null,
  overlay: null,
  custom_image: null,
  image_fit: null,
  focal_x: null,
  focal_y: null,
  template: null,
  buttons: null,
  tagline_lines: null,
  safe_area: null,
  square_safe: null,
  square_variant: null,
  block_pages: null,
  show_price: null
)
```

