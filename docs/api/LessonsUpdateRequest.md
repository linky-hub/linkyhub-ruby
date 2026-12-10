# LinkyHubApi::LessonsUpdateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **title** | **String** |  | [optional] |
| **body** | **String** |  | [optional] |
| **video_url** | **String** |  | [optional] |
| **is_preview** | **Boolean** | Readable by anyone, as the course sample. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::LessonsUpdateRequest.new(
  title: null,
  body: null,
  video_url: null,
  is_preview: null
)
```

