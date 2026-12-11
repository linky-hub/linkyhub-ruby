# LinkyHubApi::BlocksApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**blocks_audience**](BlocksApi.md#blocks_audience) | **PUT** /blocks/{blockId}/audience | Show a block only to some countries or devices. Empty lists show it to everyone. |
| [**blocks_connect_chat**](BlocksApi.md#blocks_connect_chat) | **POST** /blocks/{blockId}/chat | Turn on a CHAT block by setting up the creator’s live chat. Replies are read in the Linky Hub dashboard. |
| [**blocks_create**](BlocksApi.md#blocks_create) | **POST** /pages/{pageId}/blocks | Add a block to a page, after another block or at the end. Visible as soon as the page is published. |
| [**blocks_delete**](BlocksApi.md#blocks_delete) | **DELETE** /blocks/{blockId} | Remove a block. A product block takes its product with it. |
| [**blocks_duplicate**](BlocksApi.md#blocks_duplicate) | **POST** /blocks/{blockId}/duplicate | Copy a block, placing the copy straight after it. |
| [**blocks_move**](BlocksApi.md#blocks_move) | **POST** /blocks/{blockId}/move | Move a block between two others. Positions are computed here; never send one. |
| [**blocks_password**](BlocksApi.md#blocks_password) | **PUT** /blocks/{blockId}/password | Put a password on a link block, or null to remove it. |
| [**blocks_style**](BlocksApi.md#blocks_style) | **PUT** /blocks/{blockId}/style | Override one block’s look, for any block type: text, background, button, accent and border colours, radius, padding, font and an animation preset; device shows it on mobile or desktop only; responsive holds per-device settings overrides (e.g. { desktop: { layout: \&quot;grid2\&quot; } }) checked against the block’s schema. null clears it. |
| [**blocks_types**](BlocksApi.md#blocks_types) | **GET** /block-types | Every block type: what it is for, whether it needs Pro, whether a page can hold more than one, its settings as JSON Schema (with defaults) and the editor fields that set them. |
| [**blocks_update**](BlocksApi.md#blocks_update) | **PATCH** /blocks/{blockId} | Change a block’s settings, hide or show it, or schedule when it is visible. |


## blocks_audience

> Object blocks_audience(block_id, blocks_audience_request, opts)

Show a block only to some countries or devices. Empty lists show it to everyone.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure OAuth2 access token for authorization: atlas
  config.access_token = 'YOUR ACCESS TOKEN'
end

api_instance = LinkyHubApi::BlocksApi.new
block_id = 'block_id_example' # String | 
blocks_audience_request = LinkyHubApi::BlocksAudienceRequest.new({countries: ['countries_example'], devices: ['mobile']}) # BlocksAudienceRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Show a block only to some countries or devices. Empty lists show it to everyone.
  result = api_instance.blocks_audience(block_id, blocks_audience_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_audience: #{e}"
end
```

#### Using the blocks_audience_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_audience_with_http_info(block_id, blocks_audience_request, opts)

```ruby
begin
  # Show a block only to some countries or devices. Empty lists show it to everyone.
  data, status_code, headers = api_instance.blocks_audience_with_http_info(block_id, blocks_audience_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_audience_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **block_id** | **String** |  |  |
| **blocks_audience_request** | [**BlocksAudienceRequest**](BlocksAudienceRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## blocks_connect_chat

> Object blocks_connect_chat(block_id, opts)

Turn on a CHAT block by setting up the creator’s live chat. Replies are read in the Linky Hub dashboard.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure OAuth2 access token for authorization: atlas
  config.access_token = 'YOUR ACCESS TOKEN'
end

api_instance = LinkyHubApi::BlocksApi.new
block_id = 'block_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Turn on a CHAT block by setting up the creator’s live chat. Replies are read in the Linky Hub dashboard.
  result = api_instance.blocks_connect_chat(block_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_connect_chat: #{e}"
end
```

#### Using the blocks_connect_chat_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_connect_chat_with_http_info(block_id, opts)

```ruby
begin
  # Turn on a CHAT block by setting up the creator’s live chat. Replies are read in the Linky Hub dashboard.
  data, status_code, headers = api_instance.blocks_connect_chat_with_http_info(block_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_connect_chat_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **block_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## blocks_create

> Object blocks_create(page_id, blocks_create_request, opts)

Add a block to a page, after another block or at the end. Visible as soon as the page is published.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure OAuth2 access token for authorization: atlas
  config.access_token = 'YOUR ACCESS TOKEN'
end

api_instance = LinkyHubApi::BlocksApi.new
page_id = 'page_id_example' # String | 
blocks_create_request = LinkyHubApi::BlocksCreateRequest.new({type: 'type_example'}) # BlocksCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Add a block to a page, after another block or at the end. Visible as soon as the page is published.
  result = api_instance.blocks_create(page_id, blocks_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_create: #{e}"
end
```

#### Using the blocks_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_create_with_http_info(page_id, blocks_create_request, opts)

```ruby
begin
  # Add a block to a page, after another block or at the end. Visible as soon as the page is published.
  data, status_code, headers = api_instance.blocks_create_with_http_info(page_id, blocks_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_id** | **String** |  |  |
| **blocks_create_request** | [**BlocksCreateRequest**](BlocksCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## blocks_delete

> Object blocks_delete(block_id, opts)

Remove a block. A product block takes its product with it.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure OAuth2 access token for authorization: atlas
  config.access_token = 'YOUR ACCESS TOKEN'
end

api_instance = LinkyHubApi::BlocksApi.new
block_id = 'block_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Remove a block. A product block takes its product with it.
  result = api_instance.blocks_delete(block_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_delete: #{e}"
end
```

#### Using the blocks_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_delete_with_http_info(block_id, opts)

```ruby
begin
  # Remove a block. A product block takes its product with it.
  data, status_code, headers = api_instance.blocks_delete_with_http_info(block_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **block_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## blocks_duplicate

> Object blocks_duplicate(block_id, opts)

Copy a block, placing the copy straight after it.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure OAuth2 access token for authorization: atlas
  config.access_token = 'YOUR ACCESS TOKEN'
end

api_instance = LinkyHubApi::BlocksApi.new
block_id = 'block_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Copy a block, placing the copy straight after it.
  result = api_instance.blocks_duplicate(block_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_duplicate: #{e}"
end
```

#### Using the blocks_duplicate_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_duplicate_with_http_info(block_id, opts)

```ruby
begin
  # Copy a block, placing the copy straight after it.
  data, status_code, headers = api_instance.blocks_duplicate_with_http_info(block_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_duplicate_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **block_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## blocks_move

> Object blocks_move(block_id, blocks_move_request, opts)

Move a block between two others. Positions are computed here; never send one.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure OAuth2 access token for authorization: atlas
  config.access_token = 'YOUR ACCESS TOKEN'
end

api_instance = LinkyHubApi::BlocksApi.new
block_id = 'block_id_example' # String | 
blocks_move_request = LinkyHubApi::BlocksMoveRequest.new # BlocksMoveRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Move a block between two others. Positions are computed here; never send one.
  result = api_instance.blocks_move(block_id, blocks_move_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_move: #{e}"
end
```

#### Using the blocks_move_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_move_with_http_info(block_id, blocks_move_request, opts)

```ruby
begin
  # Move a block between two others. Positions are computed here; never send one.
  data, status_code, headers = api_instance.blocks_move_with_http_info(block_id, blocks_move_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_move_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **block_id** | **String** |  |  |
| **blocks_move_request** | [**BlocksMoveRequest**](BlocksMoveRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## blocks_password

> Object blocks_password(block_id, blocks_password_request, opts)

Put a password on a link block, or null to remove it.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure OAuth2 access token for authorization: atlas
  config.access_token = 'YOUR ACCESS TOKEN'
end

api_instance = LinkyHubApi::BlocksApi.new
block_id = 'block_id_example' # String | 
blocks_password_request = LinkyHubApi::BlocksPasswordRequest.new({password: 'password_example'}) # BlocksPasswordRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Put a password on a link block, or null to remove it.
  result = api_instance.blocks_password(block_id, blocks_password_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_password: #{e}"
end
```

#### Using the blocks_password_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_password_with_http_info(block_id, blocks_password_request, opts)

```ruby
begin
  # Put a password on a link block, or null to remove it.
  data, status_code, headers = api_instance.blocks_password_with_http_info(block_id, blocks_password_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_password_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **block_id** | **String** |  |  |
| **blocks_password_request** | [**BlocksPasswordRequest**](BlocksPasswordRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## blocks_style

> Object blocks_style(block_id, blocks_style_request, opts)

Override one block’s look, for any block type: text, background, button, accent and border colours, radius, padding, font and an animation preset; device shows it on mobile or desktop only; responsive holds per-device settings overrides (e.g. { desktop: { layout: \"grid2\" } }) checked against the block’s schema. null clears it.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure OAuth2 access token for authorization: atlas
  config.access_token = 'YOUR ACCESS TOKEN'
end

api_instance = LinkyHubApi::BlocksApi.new
block_id = 'block_id_example' # String | 
blocks_style_request = LinkyHubApi::BlocksStyleRequest.new({style: LinkyHubApi::DraftsSaveRequestBlocksInnerStyle.new}) # BlocksStyleRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Override one block’s look, for any block type: text, background, button, accent and border colours, radius, padding, font and an animation preset; device shows it on mobile or desktop only; responsive holds per-device settings overrides (e.g. { desktop: { layout: \"grid2\" } }) checked against the block’s schema. null clears it.
  result = api_instance.blocks_style(block_id, blocks_style_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_style: #{e}"
end
```

#### Using the blocks_style_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_style_with_http_info(block_id, blocks_style_request, opts)

```ruby
begin
  # Override one block’s look, for any block type: text, background, button, accent and border colours, radius, padding, font and an animation preset; device shows it on mobile or desktop only; responsive holds per-device settings overrides (e.g. { desktop: { layout: \"grid2\" } }) checked against the block’s schema. null clears it.
  data, status_code, headers = api_instance.blocks_style_with_http_info(block_id, blocks_style_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_style_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **block_id** | **String** |  |  |
| **blocks_style_request** | [**BlocksStyleRequest**](BlocksStyleRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## blocks_types

> Object blocks_types

Every block type: what it is for, whether it needs Pro, whether a page can hold more than one, its settings as JSON Schema (with defaults) and the editor fields that set them.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure OAuth2 access token for authorization: atlas
  config.access_token = 'YOUR ACCESS TOKEN'
end

api_instance = LinkyHubApi::BlocksApi.new

begin
  # Every block type: what it is for, whether it needs Pro, whether a page can hold more than one, its settings as JSON Schema (with defaults) and the editor fields that set them.
  result = api_instance.blocks_types
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_types: #{e}"
end
```

#### Using the blocks_types_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_types_with_http_info

```ruby
begin
  # Every block type: what it is for, whether it needs Pro, whether a page can hold more than one, its settings as JSON Schema (with defaults) and the editor fields that set them.
  data, status_code, headers = api_instance.blocks_types_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_types_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## blocks_update

> Object blocks_update(block_id, blocks_update_request, opts)

Change a block’s settings, hide or show it, or schedule when it is visible.

### Examples

```ruby
require 'time'
require 'linkyhub_api'
# setup authorization
LinkyHubApi.configure do |config|
  # Configure Bearer authorization: personalKey
  config.access_token = 'YOUR_BEARER_TOKEN'

  # Configure OAuth2 access token for authorization: atlas
  config.access_token = 'YOUR ACCESS TOKEN'
end

api_instance = LinkyHubApi::BlocksApi.new
block_id = 'block_id_example' # String | 
blocks_update_request = LinkyHubApi::BlocksUpdateRequest.new # BlocksUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Change a block’s settings, hide or show it, or schedule when it is visible.
  result = api_instance.blocks_update(block_id, blocks_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_update: #{e}"
end
```

#### Using the blocks_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_update_with_http_info(block_id, blocks_update_request, opts)

```ruby
begin
  # Change a block’s settings, hide or show it, or schedule when it is visible.
  data, status_code, headers = api_instance.blocks_update_with_http_info(block_id, blocks_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **block_id** | **String** |  |  |
| **blocks_update_request** | [**BlocksUpdateRequest**](BlocksUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

