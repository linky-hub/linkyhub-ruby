# LinkyHubApi::TeamsApi

All URIs are relative to *https://linkyhub.net/api/v3*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**teams_branding_get**](TeamsApi.md#teams_branding_get) | **GET** /teams/{teamId}/branding | A team’s brand kit: logo and colours. |
| [**teams_branding_update**](TeamsApi.md#teams_branding_update) | **PUT** /teams/{teamId}/branding | Set the logo and colours. Colours replace the whole set; anything but #rgb or #rrggbb is dropped. |
| [**teams_create**](TeamsApi.md#teams_create) | **POST** /teams | Create a team, owned by the creator (Business). |
| [**teams_delete**](TeamsApi.md#teams_delete) | **DELETE** /teams/{teamId} | Delete a team. Its profiles survive, detached from it. |
| [**teams_get**](TeamsApi.md#teams_get) | **GET** /teams/{teamId} | A team’s members and pending invites. |
| [**teams_invites_create**](TeamsApi.md#teams_invites_create) | **POST** /teams/{teamId}/invites | Invite someone to a team. |
| [**teams_invites_delete**](TeamsApi.md#teams_invites_delete) | **DELETE** /teams/{teamId}/invites/{inviteId} | Withdraw a pending invite. |
| [**teams_list**](TeamsApi.md#teams_list) | **GET** /teams | Teams the creator belongs to, and their role in each. |
| [**teams_members_delete**](TeamsApi.md#teams_members_delete) | **DELETE** /teams/{teamId}/members/{memberUserId} | Remove a member from a team. |
| [**teams_members_update**](TeamsApi.md#teams_members_update) | **PATCH** /teams/{teamId}/members/{memberUserId} | Change a member’s role. |
| [**teams_profiles_create**](TeamsApi.md#teams_profiles_create) | **POST** /teams/{teamId}/profiles | Add a profile to a team, under a new username, as a draft page. |
| [**teams_profiles_list**](TeamsApi.md#teams_profiles_list) | **GET** /teams/{teamId}/profiles | The extra profiles a team publishes. |
| [**teams_update**](TeamsApi.md#teams_update) | **PATCH** /teams/{teamId} | Rename a team. |


## teams_branding_get

> Object teams_branding_get(team_id)

A team’s brand kit: logo and colours.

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

api_instance = LinkyHubApi::TeamsApi.new
team_id = 'team_id_example' # String | 

begin
  # A team’s brand kit: logo and colours.
  result = api_instance.teams_branding_get(team_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_branding_get: #{e}"
end
```

#### Using the teams_branding_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> teams_branding_get_with_http_info(team_id)

```ruby
begin
  # A team’s brand kit: logo and colours.
  data, status_code, headers = api_instance.teams_branding_get_with_http_info(team_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_branding_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **team_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## teams_branding_update

> Object teams_branding_update(team_id, teams_branding_update_request, opts)

Set the logo and colours. Colours replace the whole set; anything but #rgb or #rrggbb is dropped.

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

api_instance = LinkyHubApi::TeamsApi.new
team_id = 'team_id_example' # String | 
teams_branding_update_request = LinkyHubApi::TeamsBrandingUpdateRequest.new # TeamsBrandingUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Set the logo and colours. Colours replace the whole set; anything but #rgb or #rrggbb is dropped.
  result = api_instance.teams_branding_update(team_id, teams_branding_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_branding_update: #{e}"
end
```

#### Using the teams_branding_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> teams_branding_update_with_http_info(team_id, teams_branding_update_request, opts)

```ruby
begin
  # Set the logo and colours. Colours replace the whole set; anything but #rgb or #rrggbb is dropped.
  data, status_code, headers = api_instance.teams_branding_update_with_http_info(team_id, teams_branding_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_branding_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **team_id** | **String** |  |  |
| **teams_branding_update_request** | [**TeamsBrandingUpdateRequest**](TeamsBrandingUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## teams_create

> Object teams_create(teams_create_request, opts)

Create a team, owned by the creator (Business).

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

api_instance = LinkyHubApi::TeamsApi.new
teams_create_request = LinkyHubApi::TeamsCreateRequest.new({name: 'name_example'}) # TeamsCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Create a team, owned by the creator (Business).
  result = api_instance.teams_create(teams_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_create: #{e}"
end
```

#### Using the teams_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> teams_create_with_http_info(teams_create_request, opts)

```ruby
begin
  # Create a team, owned by the creator (Business).
  data, status_code, headers = api_instance.teams_create_with_http_info(teams_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **teams_create_request** | [**TeamsCreateRequest**](TeamsCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## teams_delete

> Object teams_delete(team_id, opts)

Delete a team. Its profiles survive, detached from it.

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

api_instance = LinkyHubApi::TeamsApi.new
team_id = 'team_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Delete a team. Its profiles survive, detached from it.
  result = api_instance.teams_delete(team_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_delete: #{e}"
end
```

#### Using the teams_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> teams_delete_with_http_info(team_id, opts)

```ruby
begin
  # Delete a team. Its profiles survive, detached from it.
  data, status_code, headers = api_instance.teams_delete_with_http_info(team_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **team_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## teams_get

> Object teams_get(team_id)

A team’s members and pending invites.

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

api_instance = LinkyHubApi::TeamsApi.new
team_id = 'team_id_example' # String | 

begin
  # A team’s members and pending invites.
  result = api_instance.teams_get(team_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_get: #{e}"
end
```

#### Using the teams_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> teams_get_with_http_info(team_id)

```ruby
begin
  # A team’s members and pending invites.
  data, status_code, headers = api_instance.teams_get_with_http_info(team_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **team_id** | **String** |  |  |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## teams_invites_create

> Object teams_invites_create(team_id, teams_invites_create_request, opts)

Invite someone to a team.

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

api_instance = LinkyHubApi::TeamsApi.new
team_id = 'team_id_example' # String | 
teams_invites_create_request = LinkyHubApi::TeamsInvitesCreateRequest.new({email: 'email_example', role: 'OWNER'}) # TeamsInvitesCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Invite someone to a team.
  result = api_instance.teams_invites_create(team_id, teams_invites_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_invites_create: #{e}"
end
```

#### Using the teams_invites_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> teams_invites_create_with_http_info(team_id, teams_invites_create_request, opts)

```ruby
begin
  # Invite someone to a team.
  data, status_code, headers = api_instance.teams_invites_create_with_http_info(team_id, teams_invites_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_invites_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **team_id** | **String** |  |  |
| **teams_invites_create_request** | [**TeamsInvitesCreateRequest**](TeamsInvitesCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## teams_invites_delete

> Object teams_invites_delete(team_id, invite_id, opts)

Withdraw a pending invite.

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

api_instance = LinkyHubApi::TeamsApi.new
team_id = 'team_id_example' # String | 
invite_id = 'invite_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Withdraw a pending invite.
  result = api_instance.teams_invites_delete(team_id, invite_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_invites_delete: #{e}"
end
```

#### Using the teams_invites_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> teams_invites_delete_with_http_info(team_id, invite_id, opts)

```ruby
begin
  # Withdraw a pending invite.
  data, status_code, headers = api_instance.teams_invites_delete_with_http_info(team_id, invite_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_invites_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **team_id** | **String** |  |  |
| **invite_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## teams_list

> <PagesList200Response> teams_list

Teams the creator belongs to, and their role in each.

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

api_instance = LinkyHubApi::TeamsApi.new

begin
  # Teams the creator belongs to, and their role in each.
  result = api_instance.teams_list
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_list: #{e}"
end
```

#### Using the teams_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> teams_list_with_http_info

```ruby
begin
  # Teams the creator belongs to, and their role in each.
  data, status_code, headers = api_instance.teams_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_list_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## teams_members_delete

> Object teams_members_delete(team_id, member_user_id, opts)

Remove a member from a team.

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

api_instance = LinkyHubApi::TeamsApi.new
team_id = 'team_id_example' # String | 
member_user_id = 'member_user_id_example' # String | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Remove a member from a team.
  result = api_instance.teams_members_delete(team_id, member_user_id, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_members_delete: #{e}"
end
```

#### Using the teams_members_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> teams_members_delete_with_http_info(team_id, member_user_id, opts)

```ruby
begin
  # Remove a member from a team.
  data, status_code, headers = api_instance.teams_members_delete_with_http_info(team_id, member_user_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_members_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **team_id** | **String** |  |  |
| **member_user_id** | **String** |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## teams_members_update

> Object teams_members_update(team_id, member_user_id, teams_members_update_request, opts)

Change a member’s role.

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

api_instance = LinkyHubApi::TeamsApi.new
team_id = 'team_id_example' # String | 
member_user_id = 'member_user_id_example' # String | 
teams_members_update_request = LinkyHubApi::TeamsMembersUpdateRequest.new({role: 'OWNER'}) # TeamsMembersUpdateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Change a member’s role.
  result = api_instance.teams_members_update(team_id, member_user_id, teams_members_update_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_members_update: #{e}"
end
```

#### Using the teams_members_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> teams_members_update_with_http_info(team_id, member_user_id, teams_members_update_request, opts)

```ruby
begin
  # Change a member’s role.
  data, status_code, headers = api_instance.teams_members_update_with_http_info(team_id, member_user_id, teams_members_update_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_members_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **team_id** | **String** |  |  |
| **member_user_id** | **String** |  |  |
| **teams_members_update_request** | [**TeamsMembersUpdateRequest**](TeamsMembersUpdateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## teams_profiles_create

> Object teams_profiles_create(team_id, teams_profiles_create_request, opts)

Add a profile to a team, under a new username, as a draft page.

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

api_instance = LinkyHubApi::TeamsApi.new
team_id = 'team_id_example' # String | 
teams_profiles_create_request = LinkyHubApi::TeamsProfilesCreateRequest.new({username: 'username_example'}) # TeamsProfilesCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Add a profile to a team, under a new username, as a draft page.
  result = api_instance.teams_profiles_create(team_id, teams_profiles_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_profiles_create: #{e}"
end
```

#### Using the teams_profiles_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> teams_profiles_create_with_http_info(team_id, teams_profiles_create_request, opts)

```ruby
begin
  # Add a profile to a team, under a new username, as a draft page.
  data, status_code, headers = api_instance.teams_profiles_create_with_http_info(team_id, teams_profiles_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_profiles_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **team_id** | **String** |  |  |
| **teams_profiles_create_request** | [**TeamsProfilesCreateRequest**](TeamsProfilesCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## teams_profiles_list

> <PagesList200Response> teams_profiles_list(team_id)

The extra profiles a team publishes.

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

api_instance = LinkyHubApi::TeamsApi.new
team_id = 'team_id_example' # String | 

begin
  # The extra profiles a team publishes.
  result = api_instance.teams_profiles_list(team_id)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_profiles_list: #{e}"
end
```

#### Using the teams_profiles_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PagesList200Response>, Integer, Hash)> teams_profiles_list_with_http_info(team_id)

```ruby
begin
  # The extra profiles a team publishes.
  data, status_code, headers = api_instance.teams_profiles_list_with_http_info(team_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PagesList200Response>
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_profiles_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **team_id** | **String** |  |  |

### Return type

[**PagesList200Response**](PagesList200Response.md)

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## teams_update

> Object teams_update(team_id, teams_create_request, opts)

Rename a team.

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

api_instance = LinkyHubApi::TeamsApi.new
team_id = 'team_id_example' # String | 
teams_create_request = LinkyHubApi::TeamsCreateRequest.new({name: 'name_example'}) # TeamsCreateRequest | 
opts = {
  idempotency_key: 'idempotency_key_example' # String | A unique key per action (a UUID). A retry with the same key returns the first response (header `idempotent-replayed: true`) instead of running again; with a different request, a 409. Kept 24 hours.
}

begin
  # Rename a team.
  result = api_instance.teams_update(team_id, teams_create_request, opts)
  p result
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_update: #{e}"
end
```

#### Using the teams_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Object, Integer, Hash)> teams_update_with_http_info(team_id, teams_create_request, opts)

```ruby
begin
  # Rename a team.
  data, status_code, headers = api_instance.teams_update_with_http_info(team_id, teams_create_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Object
rescue LinkyHubApi::ApiError => e
  puts "Error when calling TeamsApi->teams_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **team_id** | **String** |  |  |
| **teams_create_request** | [**TeamsCreateRequest**](TeamsCreateRequest.md) |  |  |
| **idempotency_key** | **String** | A unique key per action (a UUID). A retry with the same key returns the first response (header &#x60;idempotent-replayed: true&#x60;) instead of running again; with a different request, a 409. Kept 24 hours. | [optional] |

### Return type

**Object**

### Authorization

[personalKey](../README.md#personalKey), [atlas](../README.md#atlas)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

