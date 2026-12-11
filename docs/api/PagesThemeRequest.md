# LinkyHubApi::PagesThemeRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **theme** | [**PagesThemeRequestTheme**](PagesThemeRequestTheme.md) |  |  |
| **draft** | **Boolean** | Write the theme into the page’s draft instead of the live page; see drafts.publish. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequest.new(
  theme: null,
  draft: null
)
```

