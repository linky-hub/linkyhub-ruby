# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsRevisions

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **retention_count** | **Integer** | Keep this many history entries; older ones are deleted. 0 &#x3D; keep all. Default 0. | [optional] |
| **auto_snapshot_on_publish** | **Boolean** | Add a history entry every time the page is published. Default true. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsRevisions.new(
  retention_count: null,
  auto_snapshot_on_publish: null
)
```

