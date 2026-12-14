# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsDomain

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **redirect_platform_url** | **Boolean** | Send visitors of linkyhub.net/{username} to the creator’s own domain. Default false. | [optional] |
| **www_preference** | **String** | Canonical form of the own domain. Default apex (as connected). | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsDomain.new(
  redirect_platform_url: null,
  www_preference: null
)
```

