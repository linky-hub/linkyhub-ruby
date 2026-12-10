# LinkyHubApi::ProductsList200ResponseDataInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **block_id** | **String** |  |  |
| **kind** | **String** |  |  |
| **name** | **String** |  |  |
| **description** | **String** |  |  |
| **images** | [**Array&lt;ProductsList200ResponseDataInnerImagesInner&gt;**](ProductsList200ResponseDataInnerImagesInner.md) |  |  |
| **price_cents** | **Integer** |  |  |
| **compare_at_cents** | **Integer** |  |  |
| **currency** | **String** |  |  |
| **is_active** | **Boolean** |  |  |
| **is_physical** | **Boolean** |  |  |
| **sold_out** | **Boolean** |  |  |
| **inventory** | **Integer** |  |  |
| **variants** | [**Array&lt;ProductsList200ResponseDataInnerVariantsInner&gt;**](ProductsList200ResponseDataInnerVariantsInner.md) |  |  |
| **sales_count** | **Integer** |  |  |
| **source** | **String** |  |  |
| **editable_in_place** | **Boolean** |  |  |
| **external_id** | **String** | Your own id for the product, as you set it. Other apps never see it. |  |
| **url** | **String** | The product on the creator’s public page; null when no block sells it. |  |
| **updated_at** | **Time** | The latest change to the product or any of its variants. |  |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::ProductsList200ResponseDataInner.new(
  id: null,
  block_id: null,
  kind: null,
  name: null,
  description: null,
  images: null,
  price_cents: null,
  compare_at_cents: null,
  currency: null,
  is_active: null,
  is_physical: null,
  sold_out: null,
  inventory: null,
  variants: null,
  sales_count: null,
  source: null,
  editable_in_place: null,
  external_id: null,
  url: null,
  updated_at: null
)
```

