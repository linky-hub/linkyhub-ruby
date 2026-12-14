# LinkyHubApi::ImportApplyRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **links** | [**Array&lt;ImportApplyRequestLinksInner&gt;**](ImportApplyRequestLinksInner.md) |  |  |
| **replace_existing** | **Boolean** |  |  |
| **include_socials** | **Boolean** |  | [optional] |
| **socials** | [**Array&lt;ImportApplyRequestSocialsInner&gt;**](ImportApplyRequestSocialsInner.md) |  | [optional] |
| **include_theme** | **Boolean** |  | [optional] |
| **theme** | [**ImportApplyRequestTheme**](ImportApplyRequestTheme.md) |  | [optional] |
| **hide_imported_links** | **Boolean** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::ImportApplyRequest.new(
  links: null,
  replace_existing: null,
  include_socials: null,
  socials: null,
  include_theme: null,
  theme: null,
  hide_imported_links: null
)
```

