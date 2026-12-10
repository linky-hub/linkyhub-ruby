# LinkyHubApi::ProductsList200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **data** | [**Array&lt;ProductsList200ResponseDataInner&gt;**](ProductsList200ResponseDataInner.md) |  |  |
| **products** | [**Array&lt;ProductsList200ResponseDataInner&gt;**](ProductsList200ResponseDataInner.md) | Deprecated: the same array as data. | [optional] |
| **next_cursor** | **String** | Pass as ?cursor&#x3D; for the next page; null on the last. |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::ProductsList200Response.new(
  data: null,
  products: null,
  next_cursor: null
)
```

