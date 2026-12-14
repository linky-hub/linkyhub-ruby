# LinkyHubApi::DraftsSaveRequestTranslationsInnerProfileOverridesLabels

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **report** | **String** | Default: “Report” | [optional] |
| **made_with** | **String** | Default: “Made with Linky Hub” | [optional] |
| **footer_text** | **String** | Default: none | [optional] |
| **language** | **String** | Default: “Language” | [optional] |
| **pages_nav** | **String** | Default: “Pages” | [optional] |
| **unpublished** | **String** | Default: “This page hasn’t been published yet.” | [optional] |
| **empty_page** | **String** | Default: “This page doesn’t have any blocks yet.” | [optional] |
| **dark_mode_on** | **String** | Default: “Switch to dark mode” | [optional] |
| **light_mode_on** | **String** | Default: “Switch to light mode” | [optional] |
| **system_mode_on** | **String** | Default: “Follow the device setting” | [optional] |
| **dark_label** | **String** | Default: “Dark” | [optional] |
| **light_label** | **String** | Default: “Light” | [optional] |
| **color_scheme** | **String** | Default: “Dark mode” | [optional] |
| **sound_on** | **String** | Default: “Turn sound on” | [optional] |
| **sound_off** | **String** | Default: “Turn sound off” | [optional] |
| **pause_background** | **String** | Default: “Pause background” | [optional] |
| **play_background** | **String** | Default: “Play background” | [optional] |
| **close** | **String** | Default: “Close” | [optional] |
| **search** | **String** | Default: “Search…” | [optional] |
| **copied** | **String** | Default: “Copied!” | [optional] |
| **link_copied** | **String** | Default: “Link copied!” | [optional] |
| **lock_wrong** | **String** | Default: “That password is not correct.” | [optional] |
| **preview_checkout_off** | **String** | Default: “Checkout is off in previews.” | [optional] |
| **months_short** | **String** | Default: “Jan,Feb,Mar,Apr,May,Jun,Jul,Aug,Sep,Oct,Nov,Dec” | [optional] |
| **verified** | **String** | Default: “Verified” | [optional] |
| **tags** | **String** | Default: “Tags” | [optional] |
| **social_profiles** | **String** | Default: “Social profiles” | [optional] |
| **jump_nav** | **String** | Default: “Jump to section” | [optional] |
| **more_images** | **String** | Default: “More images” | [optional] |
| **carousel_previous** | **String** | Default: “Previous” | [optional] |
| **carousel_next** | **String** | Default: “Next” | [optional] |
| **carousel_go_to** | **String** | Default: “Go to item {n}” | [optional] |
| **view** | **String** | Default: “View” | [optional] |
| **sold_out** | **String** | Default: “Sold out” | [optional] |
| **password_protected** | **String** | Default: “Password protected” | [optional] |
| **linked_page** | **String** | Default: “Linked page” | [optional] |
| **open_in_new_tab** | **String** | Default: “Open in a new tab” | [optional] |
| **lock_title** | **String** | Default: “{name} shared a private page” | [optional] |
| **lock_text** | **String** | Default: “Enter the password you were given to see it.” | [optional] |
| **lock_label** | **String** | Default: “Password” | [optional] |
| **lock_button** | **String** | Default: “Open page” | [optional] |
| **lock_checking** | **String** | Default: “Checking…” | [optional] |
| **lock_note** | **String** | Default: “Whoever has this password can open the page. Only share it with people you mean to.” | [optional] |
| **not_found_title** | **String** | Default: “No page here” | [optional] |
| **not_found_text** | **String** | Default: “This page doesn’t exist or has been removed.” | [optional] |
| **not_found_link** | **String** | Default: “Go to the home page” | [optional] |
| **posts_title** | **String** | Default: “Posts” | [optional] |
| **posts_back** | **String** | Default: “← {name}” | [optional] |
| **posts_newer** | **String** | Default: “Newer posts” | [optional] |
| **posts_older** | **String** | Default: “Older posts” | [optional] |
| **posts_empty** | **String** | Default: “No posts yet.” | [optional] |
| **seo_title** | **String** | Default: “{name} | Links” | [optional] |
| **seo_description** | **String** | Default: “Links from {name} on Linky Hub.” | [optional] |
| **coming_soon_title** | **String** | Default: “Coming soon” | [optional] |
| **coming_soon_text** | **String** | Default: “Launching in” | [optional] |
| **waitlist_placeholder** | **String** | Default: “Email address” | [optional] |
| **waitlist_button** | **String** | Default: “Notify me” | [optional] |
| **waitlist_done** | **String** | Default: “You’re on the list.” | [optional] |
| **consent_text** | **String** | Default: “This page uses cookies to measure visits and ads.” | [optional] |
| **consent_accept** | **String** | Default: “Accept” | [optional] |
| **consent_reject** | **String** | Default: “Reject” | [optional] |
| **consent_preferences** | **String** | Default: “Preferences” | [optional] |
| **consent_save** | **String** | Default: “Save choices” | [optional] |
| **consent_analytics** | **String** | Default: “Analytics” | [optional] |
| **consent_marketing** | **String** | Default: “Marketing” | [optional] |
| **consent_settings** | **String** | Default: “Cookie settings” | [optional] |
| **do_not_sell** | **String** | Default: “Do not sell or share my personal information” | [optional] |
| **motion_pause** | **String** | Default: “Pause motion” | [optional] |
| **motion_play** | **String** | Default: “Play motion” | [optional] |
| **language_suggest** | **String** | Default: “This page is also in {language}.” | [optional] |
| **language_suggest_switch** | **String** | Default: “Switch” | [optional] |
| **in_app_prompt** | **String** | Default: “For the best experience, open this page in your browser.” | [optional] |
| **in_app_open** | **String** | Default: “Open in browser” | [optional] |
| **in_app_copied** | **String** | Default: “Link copied. Paste it in your browser.” | [optional] |
| **preview_banner** | **String** | Default: “Draft preview — not live yet. Links work; views, clicks, forms and checkouts aren’t recorded in previews.” | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::DraftsSaveRequestTranslationsInnerProfileOverridesLabels.new(
  report: null,
  made_with: null,
  footer_text: null,
  language: null,
  pages_nav: null,
  unpublished: null,
  empty_page: null,
  dark_mode_on: null,
  light_mode_on: null,
  system_mode_on: null,
  dark_label: null,
  light_label: null,
  color_scheme: null,
  sound_on: null,
  sound_off: null,
  pause_background: null,
  play_background: null,
  close: null,
  search: null,
  copied: null,
  link_copied: null,
  lock_wrong: null,
  preview_checkout_off: null,
  months_short: null,
  verified: null,
  tags: null,
  social_profiles: null,
  jump_nav: null,
  more_images: null,
  carousel_previous: null,
  carousel_next: null,
  carousel_go_to: null,
  view: null,
  sold_out: null,
  password_protected: null,
  linked_page: null,
  open_in_new_tab: null,
  lock_title: null,
  lock_text: null,
  lock_label: null,
  lock_button: null,
  lock_checking: null,
  lock_note: null,
  not_found_title: null,
  not_found_text: null,
  not_found_link: null,
  posts_title: null,
  posts_back: null,
  posts_newer: null,
  posts_older: null,
  posts_empty: null,
  seo_title: null,
  seo_description: null,
  coming_soon_title: null,
  coming_soon_text: null,
  waitlist_placeholder: null,
  waitlist_button: null,
  waitlist_done: null,
  consent_text: null,
  consent_accept: null,
  consent_reject: null,
  consent_preferences: null,
  consent_save: null,
  consent_analytics: null,
  consent_marketing: null,
  consent_settings: null,
  do_not_sell: null,
  motion_pause: null,
  motion_play: null,
  language_suggest: null,
  language_suggest_switch: null,
  in_app_prompt: null,
  in_app_open: null,
  in_app_copied: null,
  preview_banner: null
)
```

