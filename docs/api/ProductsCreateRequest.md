# LinkyHubApi::ProductsCreateRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **description** | **String** | Plain text; line breaks are kept. | [optional] |
| **images** | [**Array&lt;ProductsCreateRequestImagesInner&gt;**](ProductsCreateRequestImagesInner.md) | The whole gallery, cover first. | [optional] |
| **price_cents** | **Integer** | In the smallest currency unit: 12.50 is 1250. |  |
| **compare_at_cents** | **Integer** | Shown struck through. Null clears it. | [optional] |
| **currency** | **String** | ISO 4217. Defaults to USD. | [optional] |
| **sold_out** | **Boolean** |  | [optional] |
| **allow_custom_amount** | **Boolean** | Pay what you want: the buyer picks the amount. | [optional] |
| **minimum_cents** | **Integer** | With allowCustomAmount: the lowest amount accepted. | [optional] |
| **is_physical** | **Boolean** | Shipped goods: checkout collects a shipping address and the order waits for fulfilment. | [optional] |
| **inventory** | **Integer** | Units in stock; null for unlimited. | [optional] |
| **page_id** | **String** | Defaults to the main page. | [optional] |
| **variants** | [**Array&lt;ProductsCreateRequestVariantsInner&gt;**](ProductsCreateRequestVariantsInner.md) |  | [optional] |
| **external_id** | **String** | Your own id for it, unique per creator for your app. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::ProductsCreateRequest.new(
  name: null,
  description: null,
  images: null,
  price_cents: null,
  compare_at_cents: null,
  currency: null,
  sold_out: null,
  allow_custom_amount: null,
  minimum_cents: null,
  is_physical: null,
  inventory: null,
  page_id: null,
  variants: null,
  external_id: null
)
```

