# LinkyHubApi::ProfileApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**profile_avatar_delete**](ProfileApi.md#profile_avatar_delete) | **DELETE** /me/avatar | Remove the avatar. |
| [**profile_avatar_upload**](ProfileApi.md#profile_avatar_upload) | **POST** /me/avatar | Replace the avatar (multipart, part \&quot;file\&quot;). |
| [**profile_get**](ProfileApi.md#profile_get) | **GET** /me | The creator this token acts for: id, username, display name, avatar and public URL. Never their email. |
| [**profile_settings_get**](ProfileApi.md#profile_settings_get) | **GET** /me/settings | Everything on the settings screen except sign-in: profile, social links, timezone, language and plan. |
| [**profile_settings_update**](ProfileApi.md#profile_settings_update) | **PATCH** /me/settings | Change the timezone or language. Name, bio and social links are PATCH /me. |
| [**profile_update**](ProfileApi.md#profile_update) | **PATCH** /me | Change the display name, bio or social links. Social links replace the whole set. |
| [**profile_username_check**](ProfileApi.md#profile_username_check) | **GET** /me/username | Whether a username is valid and free for this creator. |
| [**profile_username_update**](ProfileApi.md#profile_username_update) | **PUT** /me/username | Change the username. The page moves to the new address and old links to it stop working. |


## profile_avatar_delete

> Object profile_avatar_delete

Remove the avatar.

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

api_instance = LinkyHubApi::ProfileApi.new

begin
  # Remove the avatar.
  result = api_instance.profile_avatar_delete
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_avatar_delete: #{e}"
end
```

#### Using the profile_avatar_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> profile_avatar_delete_with_http_info

```ruby
begin
  # Remove the avatar.
  data, status_code, headers = api_instance.profile_avatar_delete_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_avatar_delete_with_http_info: #{e}"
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


## profile_avatar_upload

> Object profile_avatar_upload(file)

Replace the avatar (multipart, part \"file\").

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

api_instance = LinkyHubApi::ProfileApi.new
file = 'file_example' # String | 

begin
  # Replace the avatar (multipart, part \"file\").
  result = api_instance.profile_avatar_upload(file)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_avatar_upload: #{e}"
end
```

#### Using the profile_avatar_upload_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> profile_avatar_upload_with_http_info(file)

```ruby
begin
  # Replace the avatar (multipart, part \"file\").
  data, status_code, headers = api_instance.profile_avatar_upload_with_http_info(file)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_avatar_upload_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **file** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json


## profile_get

> <ProfileGet200Response> profile_get

The creator this token acts for: id, username, display name, avatar and public URL. Never their email.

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

api_instance = LinkyHubApi::ProfileApi.new

begin
  # The creator this token acts for: id, username, display name, avatar and public URL. Never their email.
  result = api_instance.profile_get
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_get: #{e}"
end
```

#### Using the profile_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ProfileGet200Response>, Integer, Hash)> profile_get_with_http_info

```ruby
begin
  # The creator this token acts for: id, username, display name, avatar and public URL. Never their email.
  data, status_code, headers = api_instance.profile_get_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ProfileGet200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_get_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ProfileGet200Response**](ProfileGet200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## profile_settings_get

> Object profile_settings_get

Everything on the settings screen except sign-in: profile, social links, timezone, language and plan.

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

api_instance = LinkyHubApi::ProfileApi.new

begin
  # Everything on the settings screen except sign-in: profile, social links, timezone, language and plan.
  result = api_instance.profile_settings_get
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_settings_get: #{e}"
end
```

#### Using the profile_settings_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> profile_settings_get_with_http_info

```ruby
begin
  # Everything on the settings screen except sign-in: profile, social links, timezone, language and plan.
  data, status_code, headers = api_instance.profile_settings_get_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_settings_get_with_http_info: #{e}"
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


## profile_settings_update

> Object profile_settings_update(profile_settings_update_request)

Change the timezone or language. Name, bio and social links are PATCH /me.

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

api_instance = LinkyHubApi::ProfileApi.new
profile_settings_update_request = LinkyHubApi::ProfileSettingsUpdateRequest.new # ProfileSettingsUpdateRequest | 

begin
  # Change the timezone or language. Name, bio and social links are PATCH /me.
  result = api_instance.profile_settings_update(profile_settings_update_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_settings_update: #{e}"
end
```

#### Using the profile_settings_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> profile_settings_update_with_http_info(profile_settings_update_request)

```ruby
begin
  # Change the timezone or language. Name, bio and social links are PATCH /me.
  data, status_code, headers = api_instance.profile_settings_update_with_http_info(profile_settings_update_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_settings_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_settings_update_request** | [**ProfileSettingsUpdateRequest**](ProfileSettingsUpdateRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## profile_update

> Object profile_update(profile_update_request)

Change the display name, bio or social links. Social links replace the whole set.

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

api_instance = LinkyHubApi::ProfileApi.new
profile_update_request = LinkyHubApi::ProfileUpdateRequest.new # ProfileUpdateRequest | 

begin
  # Change the display name, bio or social links. Social links replace the whole set.
  result = api_instance.profile_update(profile_update_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_update: #{e}"
end
```

#### Using the profile_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> profile_update_with_http_info(profile_update_request)

```ruby
begin
  # Change the display name, bio or social links. Social links replace the whole set.
  data, status_code, headers = api_instance.profile_update_with_http_info(profile_update_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_update_request** | [**ProfileUpdateRequest**](ProfileUpdateRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## profile_username_check

> Object profile_username_check(username)

Whether a username is valid and free for this creator.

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

api_instance = LinkyHubApi::ProfileApi.new
username = 'username_example' # String | 

begin
  # Whether a username is valid and free for this creator.
  result = api_instance.profile_username_check(username)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_username_check: #{e}"
end
```

#### Using the profile_username_check_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> profile_username_check_with_http_info(username)

```ruby
begin
  # Whether a username is valid and free for this creator.
  data, status_code, headers = api_instance.profile_username_check_with_http_info(username)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_username_check_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **username** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## profile_username_update

> Object profile_username_update(profile_username_update_request)

Change the username. The page moves to the new address and old links to it stop working.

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

api_instance = LinkyHubApi::ProfileApi.new
profile_username_update_request = LinkyHubApi::ProfileUsernameUpdateRequest.new({username: 'username_example'}) # ProfileUsernameUpdateRequest | 

begin
  # Change the username. The page moves to the new address and old links to it stop working.
  result = api_instance.profile_username_update(profile_username_update_request)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_username_update: #{e}"
end
```

#### Using the profile_username_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> profile_username_update_with_http_info(profile_username_update_request)

```ruby
begin
  # Change the username. The page moves to the new address and old links to it stop working.
  data, status_code, headers = api_instance.profile_username_update_with_http_info(profile_username_update_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling ProfileApi->profile_username_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **profile_username_update_request** | [**ProfileUsernameUpdateRequest**](ProfileUsernameUpdateRequest.md) |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

