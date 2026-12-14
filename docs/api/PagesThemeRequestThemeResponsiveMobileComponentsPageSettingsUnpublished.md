# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsUnpublished

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **mode** | **String** | What an unpublished page shows: the notice, a coming-soon page, or a redirect. Default notice. | [optional] |
| **launch_at** | **Time** | Coming soon: launch time (ISO 8601) for a countdown. | [optional] |
| **redirect_url** | **String** | Redirect: where visitors go instead. | [optional] |
| **collect_emails** | **Boolean** | Coming soon: a waitlist form that adds visitors to the creator’s audience. Default false. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsUnpublished.new(
  mode: null,
  launch_at: null,
  redirect_url: null,
  collect_emails: null
)
```

