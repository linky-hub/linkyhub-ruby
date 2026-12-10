# LinkyHubApi::AppsUpdateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  | [optional] |
| **tagline** | **String** |  | [optional] |
| **description** | **String** |  | [optional] |
| **homepage_url** | **String** | https, on a public host. | [optional] |
| **widget_url** | **String** | Framed on pages that connect the app. Omit for an API-only app. | [optional] |
| **redirect_uris** | **Array&lt;String&gt;** | Matched exactly. Public clients may also use http://127.0.0.1:&lt;port&gt; or com.example.app:/callback. | [optional] |
| **category** | **String** |  | [optional] |
| **scopes** | **Array&lt;String&gt;** | Catalogue scopes the app will ask creators for. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::AppsUpdateRequest.new(
  name: null,
  tagline: null,
  description: null,
  homepage_url: null,
  widget_url: null,
  redirect_uris: null,
  category: null,
  scopes: null
)
```

