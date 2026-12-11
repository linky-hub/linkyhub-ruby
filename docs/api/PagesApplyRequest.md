# LinkyHubApi::PagesApplyRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **spec** | [**PagesApplyRequestSpec**](PagesApplyRequestSpec.md) |  |  |
| **prune** | **Boolean** | Remove blocks that have no key. Default false: they are left alone and listed as unmanaged. | [optional] |
| **prune_fields** | **Boolean** | Clear block settings the live block has but the spec leaves out (default false: omitted settings are kept). null on a setting always clears it. | [optional] |
| **allow_empty** | **Boolean** | Allow new blocks whose required content is empty. | [optional] |
| **draft** | **Boolean** | Compare with (plan) or write to (apply) the page’s draft instead of the live page. | [optional] |
| **publish** | **Boolean** | Default true: publish the page if it is not live yet. Ignored with draft. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesApplyRequest.new(
  spec: null,
  prune: null,
  prune_fields: null,
  allow_empty: null,
  draft: null,
  publish: null
)
```

