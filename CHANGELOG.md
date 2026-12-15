# Changelog

All notable changes to this project will be documented in this file.

## [1.2.0](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/compare/v1.1.0...v1.2.0) (2026-12-15)

### Features

* **rulesets:** add opt-in leaked credentials detection ([#10](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/issues/10)) ([08b942e](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/commit/08b942ecd33bda46109f74628e1f07f591b86dc1))

## [1.1.0](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/compare/v1.0.7...v1.1.0) (2026-11-18)

### Features

* **ssl:** add advanced certificate packs ([#9](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/issues/9)) ([d8e2f2f](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/commit/d8e2f2fb70fc7c8689e97e7de7c550b17610ceb6))

## [1.0.7](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/compare/v1.0.6...v1.0.7) (2026-10-13)

### Bug Fixes

* **record:** avoid perpetual srv drift ([#8](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/issues/8)) ([ae225fd](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/commit/ae225fd9264c74ab268dcea1d255bcca20cb5deb))

## [1.0.7](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/compare/v1.0.6...v1.0.7) (2026-10-13)

### Bug Fixes

* **record:** avoid perpetual SRV updates with Cloudflare provider v5

## [1.0.6](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/compare/v1.0.5...v1.0.6) (2026-10-02)

### Bug Fixes

* keep legacy defaults for page rule status and mobile redirect ([#7](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/issues/7)) ([acc2a1d](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/commit/acc2a1de9d11f513fb7e6d107be8c9bf648a84a4))

## [1.0.5](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/compare/v1.0.4...v1.0.5) (2026-10-02)

### Bug Fixes

* **zone:** allow Free zones without a subscription object ([#6](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/issues/6)) ([999f004](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/commit/999f004343eb4ba9f1c6e2b4f273d14c1e22d016)), closes [cloudflare/terraform-provider-cloudflare#7083](https://github.com/cloudflare/terraform-provider-cloudflare/issues/7083)

## [1.0.4](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/compare/v1.0.3...v1.0.4) (2026-10-02)

### Bug Fixes

* **record:** move legacy cloudflare_record state to cloudflare_dns_record ([#5](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/issues/5)) ([b9e770b](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/commit/b9e770bab56b36733c23adf68c9a232051eb1f75))

## [1.0.3](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/compare/v1.0.2...v1.0.3) (2026-10-02)

### Bug Fixes

* **zone:** build settings for_each without a conditional ([#4](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/issues/4)) ([b0f4d40](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/commit/b0f4d404044f538aeffc2e16d5f87fb2a7049cb6))

## [1.0.2](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/compare/v1.0.1...v1.0.2) (2026-10-02)

### Bug Fixes

* **rulesets:** accept rules with different shapes ([#3](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/issues/3)) ([2b49cc8](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/commit/2b49cc8a5de11ad89876a4beea74e51b21e721e5))

## [1.0.1](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/compare/v1.0.0...v1.0.1) (2026-10-02)

### Bug Fixes

* **record:** preserve comment and tags ([#2](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/issues/2)) ([98e6784](https://github.com/ganexcloud/terraform-cloudflare-cloudflare/commit/98e6784d2d445ce3be7d7ac8a81c558121f6ff8c))

## 1.0.0 (2026-10-01)

### Features

* **terraform:** add cloudflare module ([#1](https://github.com/ganexcloud/terraform-cloudflare/issues/1)) ([9c1ff7a](https://github.com/ganexcloud/terraform-cloudflare/commit/9c1ff7a4773fce323ea3b77f1f5ecb913e4f5a13))
