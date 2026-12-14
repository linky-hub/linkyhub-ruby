# LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsSeo

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **index** | **Boolean** | Let search engines list the page. Default true (drafts and locked pages are never indexed). | [optional] |
| **follow** | **Boolean** | Let search engines follow the page’s links. Default true. | [optional] |
| **noarchive** | **Boolean** | Ask search engines not to keep a cached copy. Default false. | [optional] |
| **noimageindex** | **Boolean** | Ask search engines not to index the page’s images. Default false. | [optional] |
| **og_type** | **String** | Open Graph type. Default profile. | [optional] |
| **twitter_card** | **String** | X/Twitter card size. Default summary_large_image. | [optional] |
| **twitter_handle** | **String** | The creator’s X handle (twitter:creator). | [optional] |
| **og_image_alt** | **String** | Alt text of the share image. Default the page title. | [optional] |
| **site_name** | **String** | og:site_name, {name}/{username} filled in. Default {name}. | [optional] |
| **twitter_site** | **String** | twitter:site handle. Default none. | [optional] |
| **locked_preview** | **String** | Password-protected pages: full shares name and bio as usual; minimal shares only the name. Default full. | [optional] |
| **share_image_host** | **String** | Served through your own site (proxy): site links the share image on your address (needs a proxy snippet copied after this option existed). Default linkyhub. | [optional] |
| **schema_type** | **String** | What the page is about. Default Person. | [optional] |
| **schema_same_as** | **String** | auto: the social links become sameAs. Default auto. | [optional] |
| **schema_blocks** | **Boolean** | Include the blocks’ nodes (FAQ, products, events, reviews, videos, locations, releases). Default true. | [optional] |
| **include_in_sitemap** | **Boolean** | List the page in sitemaps. Default true (never when not indexed). | [optional] |
| **verify_google** | **String** | google-site-verification content. | [optional] |
| **verify_bing** | **String** | msvalidate.01 content. | [optional] |
| **verify_pinterest** | **String** | p:domain_verify content. | [optional] |
| **verify_yandex** | **String** | yandex-verification content. | [optional] |
| **verify_facebook** | **String** | facebook-domain-verification content. | [optional] |
| **title_suffix** | **String** | Appended to the title, e.g. \&quot; | Shop\&quot;. Default none. | [optional] |
| **description_max_length** | **Integer** | Trim the description at a word boundary to this length. Unset &#x3D; as written. | [optional] |
| **og_locale** | **Boolean** | Emit og:locale and og:locale:alternate from the page’s languages. Default true. | [optional] |
| **canonical** | **String** | auto: site URL &gt; custom domain &gt; Linky Hub URL; verified: like auto, but the site URL only once the site check has passed; url: canonicalUrl. Default auto. | [optional] |
| **canonical_url** | **String** | The canonical when canonical is url. | [optional] |
| **site_recheck_days** | **Integer** | canonical verified: re-run the site check this often (days); a site that no longer serves the page loses the mark. 0 &#x3D; never. Default 7. | [optional] |
| **ai_crawlers** | **String** | On a custom domain, robots.txt allows or blocks AI crawlers (GPTBot, ClaudeBot, PerplexityBot…). Default allow. | [optional] |
| **llms_txt** | **Boolean** | Serve an llms.txt for the page (/{username}/llms.txt, /llms.txt on a custom domain). Default false. | [optional] |
| **index_now** | **Boolean** | Tell IndexNow engines (Bing, Yandex…) when the page changes. Default false. | [optional] |
| **rename_redirect_days** | **Integer** | After a username change, the old /{username} redirects here for this many days. Default 0 (off). | [optional] |
| **preload_hero** | **Boolean** | Load the header avatar first (fetchpriority&#x3D;high) for a faster LCP. Default false. | [optional] |
| **list_in_sitemap** | **Boolean** | List the page in the linkyhub.net sitemap. Default false. | [optional] |
| **sitemap_priority** | **Float** | Sitemap priority, 0–1. Default 0.5 (not emitted when unset). | [optional] |
| **focus_keyword** | **String** | Keyword the SEO checklist looks for in title, description, name and alt text. | [optional] |
| **checklist** | **Boolean** | Show the SEO checklist in the editor. Default true. | [optional] |
| **publish_warnings** | **Boolean** | Show the count of open SEO checklist items on the Publish button. Default true. | [optional] |
| **preview_targets** | **String** | Previews in the SEO tab: all (Google, iMessage, X), google, share (iMessage and X) or none. Default all. | [optional] |
| **structured_data** | **Boolean** | One schema.org JSON-LD graph: ProfilePage and its entity, plus FAQ, products, events, reviews, videos, releases and locations from blocks (schemaBlocks; each block can opt out). Default false. | [optional] |

## Example

```ruby
require 'linkyhub_api'

instance = LinkyHubApi::PagesThemeRequestThemeResponsiveMobileComponentsPageSettingsSeo.new(
  index: null,
  follow: null,
  noarchive: null,
  noimageindex: null,
  og_type: null,
  twitter_card: null,
  twitter_handle: null,
  og_image_alt: null,
  site_name: null,
  twitter_site: null,
  locked_preview: null,
  share_image_host: null,
  schema_type: null,
  schema_same_as: null,
  schema_blocks: null,
  include_in_sitemap: null,
  verify_google: null,
  verify_bing: null,
  verify_pinterest: null,
  verify_yandex: null,
  verify_facebook: null,
  title_suffix: null,
  description_max_length: null,
  og_locale: null,
  canonical: null,
  canonical_url: null,
  site_recheck_days: null,
  ai_crawlers: null,
  llms_txt: null,
  index_now: null,
  rename_redirect_days: null,
  preload_hero: null,
  list_in_sitemap: null,
  sitemap_priority: null,
  focus_keyword: null,
  checklist: null,
  publish_warnings: null,
  preview_targets: null,
  structured_data: null
)
```

