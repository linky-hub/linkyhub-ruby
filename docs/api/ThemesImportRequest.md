# LinkyHubApi::ThemesImportRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **document** | [**ThemesImportRequestDocument**](ThemesImportRequestDocument.md) |  |  |
| **include_blocks** | **Boolean** |  | [optional] |
| **to_draft** | **Boolean** |  | [optional] |
| **dry_run** | **Boolean** | Validate only. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::ThemesImportRequest.new(
  document: null,
  include_blocks: null,
  to_draft: null,
  dry_run: null
)
```

