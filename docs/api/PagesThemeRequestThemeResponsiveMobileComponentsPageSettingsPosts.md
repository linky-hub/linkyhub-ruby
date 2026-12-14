# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsPosts

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **enabled** | **Boolean** | Publish your own articles at /{username}/p (Dashboard → Posts). Default false. | [optional] |
| **rss** | **Boolean** | Serve an RSS feed of the posts at /{username}/feed.xml. Default true when posts are on. | [optional] |
| **per_page** | **Integer** | Posts per page on the /{username}/p index. Default 10. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsPosts.new(
  enabled: null,
  rss: null,
  per_page: null
)
```

