# LinkyHubApi::PagesApplyRequestSpec

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **username** | **String** | A guard: apply refuses when it is not the page owner’s username. | [optional] |
| **profile** | [**PagesPlanRequestProfile**](PagesPlanRequestProfile.md) |  | [optional] |
| **theme** | [**PagesPlanRequestTheme**](PagesPlanRequestTheme.md) |  | [optional] |
| **seo** | [**PagesPlanRequestSeo**](PagesPlanRequestSeo.md) |  | [optional] |
| **hide_branding** | **Boolean** |  | [optional] |
| **site** | **String** | Where the page lives on your own site (Pro); null clears it. See /site. | [optional] |
| **link_settings** | [**PagesPlanRequestLinkSettings**](PagesPlanRequestLinkSettings.md) |  | [optional] |
| **blocks** | [**Array&lt;PagesPlanRequestBlocksInner&gt;**](PagesPlanRequestBlocksInner.md) |  |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesApplyRequestSpec.new(
  username: null,
  profile: null,
  theme: null,
  seo: null,
  hide_branding: null,
  site: null,
  link_settings: null,
  blocks: null
)
```

