# LinkyHubApi::DraftsSaveRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **theme** | [**PagesThemeRequestTheme**](PagesThemeRequestTheme.md) |  | [optional] |
| **blocks** | [**Array&lt;DraftsSaveRequestBlocksInner&gt;**](DraftsSaveRequestBlocksInner.md) |  | [optional] |
| **translations** | [**Array&lt;DraftsSaveRequestTranslationsInner&gt;**](DraftsSaveRequestTranslationsInner.md) | Per-language name, bio and SEO; block text goes in each block’s locales. | [optional] |
| **profile** | [**DraftsSaveRequestProfile**](DraftsSaveRequestProfile.md) |  | [optional] |
| **seo** | [**DraftsSaveRequestSeo**](DraftsSaveRequestSeo.md) |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::DraftsSaveRequest.new(
  theme: null,
  blocks: null,
  translations: null,
  profile: null,
  seo: null
)
```

