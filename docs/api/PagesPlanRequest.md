# LinkyHubApi::PagesPlanRequest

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
| **prune** | **Boolean** | Remove blocks that have no key. Default false: they are left alone and listed as unmanaged. | [optional] |
| **prune_fields** | **Boolean** | Clear block settings the live block has but the spec leaves out (default false: omitted settings are kept). null on a setting always clears it. | [optional] |
| **allow_empty** | **Boolean** | Allow new blocks whose required content is empty. | [optional] |
| **draft** | **Boolean** | Compare with (plan) or write to (apply) the page’s draft instead of the live page. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesPlanRequest.new(
  username: null,
  profile: null,
  theme: null,
  seo: null,
  hide_branding: null,
  site: null,
  link_settings: null,
  blocks: null,
  prune: null,
  prune_fields: null,
  allow_empty: null,
  draft: null
)
```

