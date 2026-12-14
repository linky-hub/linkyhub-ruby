# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsCache

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **cdn** | **Boolean** | Let CDNs (yours or ours) cache this page when nothing on it varies per visitor. Default false. | [optional] |
| **s_max_age** | **Integer** | Seconds a CDN may serve its copy. Default 300. | [optional] |
| **stale_while_revalidate** | **Integer** | Seconds a CDN may serve a stale copy while it refetches. Default 3600. | [optional] |
| **cloudflare_purge** | **Boolean** | Purge your own Cloudflare zone (Integrations → Cloudflare) when the page changes. Default false. | [optional] |
| **cloudflare_purge_mode** | **String** | files: every URL of the page (base, each language, ?lang&#x3D;), any plan. prefixes: also purge by path prefix (Cloudflare Enterprise). Default files. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsCache.new(
  cdn: null,
  s_max_age: null,
  stale_while_revalidate: null,
  cloudflare_purge: null,
  cloudflare_purge_mode: null
)
```

