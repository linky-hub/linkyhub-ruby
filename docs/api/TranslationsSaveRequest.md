# LinkyHubApi::TranslationsSaveRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_overrides** | [**TranslationsSaveRequestProfileOverrides**](TranslationsSaveRequestProfileOverrides.md) |  | [optional] |
| **block_overrides** | **Hash&lt;String, Object&gt;** | By block id: translated values for the keys translations.list names. | [optional] |
| **seo_title** | **String** |  | [optional] |
| **seo_description** | **String** |  | [optional] |
| **is_published** | **Boolean** |  | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::TranslationsSaveRequest.new(
  profile_overrides: null,
  block_overrides: null,
  seo_title: null,
  seo_description: null,
  is_published: null
)
```

