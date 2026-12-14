# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsMedia

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **placeholder** | **String** | Placeholder while loading: poster | blur | dominant | surface | skeleton | none | [optional] |
| **reveal** | **String** | Reveal: fade | blur-to-sharp | scale-in | slide-up | wipe | dissolve | none | [optional] |
| **duration** | **Integer** | Reveal duration (ms, 0 to 3000) | [optional] |
| **easing** | **String** | Reveal easing: ease | ease-in | ease-out | ease-in-out | linear | spring | [optional] |
| **delay** | **Integer** | Reveal delay (ms, 0 to 2000) | [optional] |
| **background** | **String** | Background behind media | [optional] |
| **preload** | **String** | Loading: eager | near | lazy | [optional] |
| **near_margin** | **Integer** | Start loading this far before view (px, 0 to 2000) | [optional] |
| **keep_last_frame** | **Boolean** | Paused video keeps its last frame (default true) | [optional] |
| **poster_fit** | **String** | Poster fit: cover | contain | [optional] |
| **srcset** | **String** | Responsive image sizes (srcset): off | on | [optional] |
| **quality** | **Integer** | Image quality with responsive sizes (%, 30 to 100) | [optional] |
| **priority** | **String** | Fetch priority: auto | high | low | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsMedia.new(
  placeholder: null,
  reveal: null,
  duration: null,
  easing: null,
  delay: null,
  background: null,
  preload: null,
  near_margin: null,
  keep_last_frame: null,
  poster_fit: null,
  srcset: null,
  quality: null,
  priority: null
)
```

