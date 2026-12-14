# LinkyHubApi::PagesThemeRequestThemeMotionEffectsDefaults

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **block** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **title** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **item** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **icon** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **media** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **button** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **value** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **avatar** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **name** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **bio** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **tagline** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **social** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **surface** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **input** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **divider** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **header** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **footer** | [**Array&lt;BlocksCreateRequestStyleEffectsBlockInner&gt;**](BlocksCreateRequestStyleEffectsBlockInner.md) |  | [optional] |
| **controls** | **Boolean** | Also apply these effects to built-in controls (carousel arrows, video overlays, close and skip buttons; elements with data-lh-ui). Default: creator content only. | [optional] |
| **inherit** | **Boolean** | Sections: also apply these part effects to the blocks inside (a nested block that sets its own wins). Default: the section&#39;s own parts only. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeMotionEffectsDefaults.new(
  block: null,
  title: null,
  item: null,
  icon: null,
  media: null,
  button: null,
  value: null,
  avatar: null,
  name: null,
  bio: null,
  tagline: null,
  social: null,
  surface: null,
  input: null,
  divider: null,
  header: null,
  footer: null,
  controls: null,
  inherit: null
)
```

