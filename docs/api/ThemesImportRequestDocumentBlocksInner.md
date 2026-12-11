# LinkyHubApi::ThemesImportRequestDocumentBlocksInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** | Stable name from a page spec; unique per page. | [optional] |
| **type** | **String** |  |  |
| **settings** | **Object** |  | [optional] |
| **style** | [**DraftsSaveRequestBlocksInnerStyle**](DraftsSaveRequestBlocksInnerStyle.md) |  | [optional] |
| **hidden** | **Boolean** |  | [optional] |
| **locales** | **Hash&lt;String, Object&gt;** | By language: this block’s translation override (text, swapped media, list items, _hidden). Omitted keeps what the live page has. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::ThemesImportRequestDocumentBlocksInner.new(
  key: null,
  type: null,
  settings: null,
  style: null,
  hidden: null,
  locales: null
)
```

