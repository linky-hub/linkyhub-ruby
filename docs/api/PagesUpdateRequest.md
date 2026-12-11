# LinkyHubApi::PagesUpdateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **seo_title** | **String** |  | [optional] |
| **seo_description** | **String** |  | [optional] |
| **og_image_url** | **String** | Share image (og:image), 1200×630 works best; upload with POST /media. null uses the generated card. | [optional] |
| **custom_css** | **String** |  | [optional] |
| **hide_branding** | **Boolean** |  | [optional] |
| **link_settings** | [**PagesUpdateRequestLinkSettings**](PagesUpdateRequestLinkSettings.md) |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesUpdateRequest.new(
  seo_title: null,
  seo_description: null,
  og_image_url: null,
  custom_css: null,
  hide_branding: null,
  link_settings: null
)
```

