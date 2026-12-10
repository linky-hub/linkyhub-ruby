# LinkyHubApi::AppsCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **slug** | **String** | Lowercase letters, numbers and single hyphens. Fixed once registered. |  |
| **name** | **String** |  |  |
| **tagline** | **String** |  | [optional] |
| **description** | **String** |  | [optional] |
| **homepage_url** | **String** | https, on a public host. |  |
| **widget_url** | **String** | Framed on pages that connect the app. Omit for an API-only app. | [optional] |
| **redirect_uris** | **Array&lt;String&gt;** | Matched exactly. Public clients may also use http://127.0.0.1:&lt;port&gt; or com.example.app:/callback. |  |
| **category** | **String** |  | [optional] |
| **scopes** | **Array&lt;String&gt;** | Catalogue scopes the app will ask creators for. |  |
| **is_public** | **Boolean** | No secret: mobile, desktop and CLI apps (PKCE and the device flow). Fixed once registered. | [optional] |
| **accept_terms** | **Object** |  |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::AppsCreateRequest.new(
  slug: null,
  name: null,
  tagline: null,
  description: null,
  homepage_url: null,
  widget_url: null,
  redirect_uris: null,
  category: null,
  scopes: null,
  is_public: null,
  accept_terms: null
)
```

