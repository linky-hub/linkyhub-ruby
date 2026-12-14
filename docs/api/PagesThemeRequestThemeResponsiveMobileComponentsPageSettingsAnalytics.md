# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsAnalytics

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **link_detail_range** | **String** | Range a link’s detail opens on. Default 30d. | [optional] |
| **campaigns** | **Boolean** | Show a Campaigns table (utm_source / medium / campaign on visits). Default false. | [optional] |
| **geo** | **String** | Places below country level. Default country (no extra table). | [optional] |
| **funnel** | **Boolean** | Show the view → product click → checkout → paid funnel and revenue by source. Default false. | [optional] |
| **digest** | **String** | The email summary: weekly (Mondays, last 7 days) or monthly (first Monday, last 28 days). Default weekly. | [optional] |
| **digest_recipients** | **String** | Extra addresses for the summary, comma-separated. The account email always gets it. | [optional] |
| **digest_top_links** | **Boolean** | Summary: list the top links. Default false. | [optional] |
| **digest_countries** | **Boolean** | Summary: list the top countries. Default false. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsAnalytics.new(
  link_detail_range: null,
  campaigns: null,
  geo: null,
  funnel: null,
  digest: null,
  digest_recipients: null,
  digest_top_links: null,
  digest_countries: null
)
```

