# Changelog

## 2.7.0 (2026-11-25)

- Added `seo-geo`: ecommerce SEO for Shopify/independent stores + GEO (Generative Engine Optimization) for ChatGPT, Perplexity and Google AI Overviews, with CoreSeat worked examples and JSON-LD template
- Added `tiktok-shop`: TikTok Shop US playbook covering unit economics, local US fulfillment SLAs & FBT, product listings, affiliate seeding & commission tiers, shoppable videos, LIVE basics, GMV Max coordination and a 30-day CoreSeat launch example
- Added `customer-support-and-disputes`: overseas customer support SOP, return vs. keep-the-item math, native English reply templates (China-direct and US-warehouse variants), Stripe/PayPal/Shopify Payments chargeback prevention & representment evidence checklist, and FTC-compliant negative review replies
- Unified all legacy `SKILL.zh.md` files (`paid-ads`, `growth-strategy`, `ugc-video`, `ads-optimization`, `cold-outreach`, `ad-copy`, `email-marketing`) into concise Chinese navigation guides linking directly to `references/`

## 2.6.1 (2026-11-25)

- Fixed Claude Code plugin install commands in `README.md` (`/plugin marketplace add` + `/plugin install marketing-skill-hub@aronhy-marketing`), added `network-environment` to the top intro, and added an inline usage example
- Fixed duplicate `## Related skills` section in `cold-outreach/SKILL.md`
- Refactored `ad-copy/SKILL.md` and `email-marketing/SKILL.md` to match the concise routing-table structure in `AGENTS.md` (moved details into `references/`)
- Trimmed overly long `description` fields in `growth-strategy`, `network-environment`, `paid-ads` and `social-media` to reduce prompt overhead
- Updated `paid-ads/references/peak-season-bfcm.md` key dates to 2027 with calculation rules (aligned with `global-holidays.md`)
- Added Microsoft (Outlook / Hotmail) bulk sender requirements in `cold-outreach/references/cold-email-setup.md`
- Clarified the CPA decomposition formula `(CPM ÷ 1000) ÷ (CTR × CVR)` across `ads-optimization` and `glossary.md`
- Hardened `scripts/validate-skills.sh` (per-skill failure tracking, stricter reference checks, orphan detection, line/description limits, JSON validation) and added GitHub Actions CI (`.github/workflows/validate.yml`)
- Improved `skills/ugc-video/scripts/extract_frames.sh` with `ffmpeg`/`ffprobe` dependency checks, short-video guard and `-fps_mode vfr` compatibility

## 2.6.0 (2026-11-08)

- Added `network-environment` (网络环境检测): reads an IP check (e.g. ping123.app), rates ads back office, store, social and cold email scenarios, and gives fixes; references on IP types, platform risk signals, scenarios and incidents

## 2.5.0 (2026-11-08)

- `paid-ads`: added account setup (self-serve vs official agency), small-budget start, peak season (Black Friday, Cyber Monday, Christmas), catalogs and retargeting
- `growth-strategy`: added a global holiday calendar (US, Canada, Europe, Southeast Asia, Latin America, Russia) and market notes (language, platforms, payments, tax, compliance, sanctions)

## 2.4.0 (2026-11-03)

- Added `social-media` (社媒运营): TikTok, Instagram, YouTube, other platforms (Facebook, Pinterest, X, Reddit, LinkedIn) and a content system with repurposing, pillars, weekly cadence and a content calendar
- Added social media terms to the glossary

## 2.3.0 (2026-11-03)

- Added a beginner FAQ with 100 questions in 10 categories (`growth-strategy/references/beginner-faq.md`): product choice, platforms, company and payments, US taxes and tariffs, IP and compliance, websites, ads, creatives and creators, logistics and customer service, bans and risk
- Added a bilingual glossary for beginners (`growth-strategy/references/glossary.md`) with a worked example tying the core ad metrics together
- Every skill now explains abbreviations in plain words for new users
- Ads skills accept screenshots or pasted data

## 2.2.0 (2026-11-02)

- Every skill now asks where goods ship from (China direct vs local stock: US warehouse, 3PL, FBA, MCF)
- Added `growth-strategy/references/fulfillment.md` with two playbooks and a comparison table
- Skill improvements from a full test run: read references first, stay focused, offer to save product context

## 2.1.0 (2026-11-02)

- Added `conversational-sales` (私域成交): lead intake, lead qualification, chat scripts, FAQ library

## 2.0.0 (2026-11-02)

- Merged 19 skills into 7: `growth-strategy`, `paid-ads`, `ad-copy`, `ugc-video`, `ads-optimization`, `cold-outreach`, `email-marketing`
- Short `SKILL.md` entry points with routing tables; detailed playbooks moved to `references/`
- Added worked examples and templates for every area (fictional CoreSeat and Brightwell Drinkware)
- Added shared product context (`.agents/product-context.md`) read by every skill
- Added Claude Code plugin and marketplace manifests
- Added `scripts/validate-skills.sh`, `AGENTS.md`, `CONTRIBUTING.md`

## 1.0.0 (2026-11-02)

- Initial release: 19 skills in English and Chinese
