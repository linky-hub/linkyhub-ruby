# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsConsent

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **mode** | **String** | banner: tracking pixels load only after the visitor accepts. Default none (pixels load at once). | [optional] |
| **regions** | **String** | Who sees the banner: everyone, or only visitors in the EU/EEA, UK and Switzerland (unknown country counts as EU). Default eu-uk. | [optional] |
| **remember_days** | **Integer** | Days a choice is remembered. Default 180. | [optional] |
| **position** | **String** | Where the banner sits. Default bottom. | [optional] |
| **style** | **String** | Full-width bar or a floating card. Default bar. | [optional] |
| **show_reject** | **Boolean** | Show a Reject button next to Accept. Default true. | [optional] |
| **google_consent_mode** | **Boolean** | Load Google Analytics at once in Consent Mode (no cookies until accepted). Default true. | [optional] |
| **granular** | **Boolean** | Banner gets a Preferences panel with an Analytics and a Marketing switch. Default false (Accept/Reject only). | [optional] |
| **provider** | **String** | Who asks for consent: builtin (our banner) or the creator’s own consent tool, connected under Pixels. A tool replaces the banner and gates pixels by its own per-category answer; nothing loads until it grants. Default builtin. | [optional] |
| **respect_gpc** | **Boolean** | Treat Global Privacy Control / Do Not Track as a reject. Default false. | [optional] |
| **gpc_scope** | **String** | What GPC/DNT rejects: marketing only, or analytics too. Default marketing. | [optional] |
| **eu_mode** | **String** | EU/EEA, UK, Switzerland (and unknown country). Default opt-in. | [optional] |
| **us_mode** | **String** | US states with privacy laws (all of the US when the state is unknown). Default: as otherMode. | [optional] |
| **other_mode** | **String** | Everywhere else. Default opt-in with regions all, else none. | [optional] |
| **reopen_link** | **String** | Where the “Cookie settings” link sits once a choice is made (label: consentSettings). Default none; window.lhConsent.open() works either way. | [optional] |
| **do_not_sell_link** | **Boolean** | In opt-out regions, show “Do not sell or share my personal information” in the footer (label: doNotSell). Default true. | [optional] |
| **client_geo** | **Boolean** | When the server cannot place the visitor (a creator proxy that forwards no visitor IP), the browser asks Linky Hub for its own country/state (up to 1.5 s) before falling back to the strictest rules. Default true. | [optional] |
| **cmp_timeout_ms** | **Integer** | With a consent tool: how long to wait for its answer before falling back to our own rule, and only in a detected opt-out region (unknown region stays closed). Default 3000. | [optional] |
| **lucida_mode** | **String** | Lucida before analytics consent. block: not loaded until granted; cookieless: loads at once, counting anonymously with no lc_* cookies or replay (needs cookieless mode on in the Lucida project), upgraded to full identity when analytics is granted. Default block. | [optional] |
| **reload_on_withdraw** | **Boolean** | Reload the page after a visitor withdraws consent, as well as revoking at once. Default false. | [optional] |
| **records** | **Boolean** | Keep proof of each choice (pseudonymous id, choices, banner version, region, browser family; no IP). Default false. | [optional] |
| **record_retention_months** | **Integer** | Months consent records are kept. Default 12. | [optional] |
| **google_mode** | **String** | Consent Mode v2. basic: only Google Analytics loads before consent (as before); advanced: Google Ads and GTM load too, sending cookieless pings until granted. Default basic. | [optional] |
| **google_url_passthrough** | **Boolean** | Consent Mode url_passthrough: carry ad click ids in links while cookies are denied. Default false. | [optional] |
| **google_ads_data_redaction** | **Boolean** | Consent Mode ads_data_redaction while ad_storage is denied. Default false. | [optional] |
| **google_wait_for_update** | **Integer** | Consent Mode wait_for_update in ms (0 &#x3D; off). Default 0. | [optional] |
| **google_region_defaults** | **Boolean** | Apply the denied defaults only to EU/EEA, UK and Switzerland; granted elsewhere. Default false (denied everywhere). | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsConsent.new(
  mode: null,
  regions: null,
  remember_days: null,
  position: null,
  style: null,
  show_reject: null,
  google_consent_mode: null,
  granular: null,
  provider: null,
  respect_gpc: null,
  gpc_scope: null,
  eu_mode: null,
  us_mode: null,
  other_mode: null,
  reopen_link: null,
  do_not_sell_link: null,
  client_geo: null,
  cmp_timeout_ms: null,
  lucida_mode: null,
  reload_on_withdraw: null,
  records: null,
  record_retention_months: null,
  google_mode: null,
  google_url_passthrough: null,
  google_ads_data_redaction: null,
  google_wait_for_update: null,
  google_region_defaults: null
)
```

