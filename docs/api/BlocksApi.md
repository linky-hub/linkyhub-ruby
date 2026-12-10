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
| [**blocks_update**](BlocksApi.md#blocks_update) | **PATCH** /blocks/{blockId} | Change a block’s settings, hide or show it, or schedule when it is visible. |


## blocks_audience

> Object blocks_audience(block_id, blocks_audience_request)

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

begin
  # Show a block only to some countries or devices. Empty lists show it to everyone.
  result = api_instance.blocks_audience(block_id, blocks_audience_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_audience: #{e}"
end
```

#### Using the blocks_audience_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_audience_with_http_info(block_id, blocks_audience_request)

```ruby
begin
  # Show a block only to some countries or devices. Empty lists show it to everyone.
  data, status_code, headers = api_instance.blocks_audience_with_http_info(block_id, blocks_audience_request)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## blocks_connect_chat

> Object blocks_connect_chat(block_id)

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

begin
  # Turn on a CHAT block by setting up the creator’s live chat. Replies are read in the Linky Hub dashboard.
  result = api_instance.blocks_connect_chat(block_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_connect_chat: #{e}"
end
```

#### Using the blocks_connect_chat_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_connect_chat_with_http_info(block_id)

```ruby
begin
  # Turn on a CHAT block by setting up the creator’s live chat. Replies are read in the Linky Hub dashboard.
  data, status_code, headers = api_instance.blocks_connect_chat_with_http_info(block_id)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## blocks_create

> Object blocks_create(page_id, blocks_create_request)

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

begin
  # Add a block to a page, after another block or at the end. Visible as soon as the page is published.
  result = api_instance.blocks_create(page_id, blocks_create_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_create: #{e}"
end
```

#### Using the blocks_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_create_with_http_info(page_id, blocks_create_request)

```ruby
begin
  # Add a block to a page, after another block or at the end. Visible as soon as the page is published.
  data, status_code, headers = api_instance.blocks_create_with_http_info(page_id, blocks_create_request)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## blocks_delete

> Object blocks_delete(block_id)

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

begin
  # Remove a block. A product block takes its product with it.
  result = api_instance.blocks_delete(block_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_delete: #{e}"
end
```

#### Using the blocks_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_delete_with_http_info(block_id)

```ruby
begin
  # Remove a block. A product block takes its product with it.
  data, status_code, headers = api_instance.blocks_delete_with_http_info(block_id)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## blocks_duplicate

> Object blocks_duplicate(block_id)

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

begin
  # Copy a block, placing the copy straight after it.
  result = api_instance.blocks_duplicate(block_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_duplicate: #{e}"
end
```

#### Using the blocks_duplicate_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_duplicate_with_http_info(block_id)

```ruby
begin
  # Copy a block, placing the copy straight after it.
  data, status_code, headers = api_instance.blocks_duplicate_with_http_info(block_id)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## blocks_move

> Object blocks_move(block_id, blocks_move_request)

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

begin
  # Move a block between two others. Positions are computed here; never send one.
  result = api_instance.blocks_move(block_id, blocks_move_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_move: #{e}"
end
```

#### Using the blocks_move_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_move_with_http_info(block_id, blocks_move_request)

```ruby
begin
  # Move a block between two others. Positions are computed here; never send one.
  data, status_code, headers = api_instance.blocks_move_with_http_info(block_id, blocks_move_request)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## blocks_password

> Object blocks_password(block_id, blocks_password_request)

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

begin
  # Put a password on a link block, or null to remove it.
  result = api_instance.blocks_password(block_id, blocks_password_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_password: #{e}"
end
```

#### Using the blocks_password_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_password_with_http_info(block_id, blocks_password_request)

```ruby
begin
  # Put a password on a link block, or null to remove it.
  data, status_code, headers = api_instance.blocks_password_with_http_info(block_id, blocks_password_request)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## blocks_update

> Object blocks_update(block_id, blocks_update_request)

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

begin
  # Change a block’s settings, hide or show it, or schedule when it is visible.
  result = api_instance.blocks_update(block_id, blocks_update_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling BlocksApi->blocks_update: #{e}"
end
```

#### Using the blocks_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> blocks_update_with_http_info(block_id, blocks_update_request)

```ruby
begin
  # Change a block’s settings, hide or show it, or schedule when it is visible.
  data, status_code, headers = api_instance.blocks_update_with_http_info(block_id, blocks_update_request)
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

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

