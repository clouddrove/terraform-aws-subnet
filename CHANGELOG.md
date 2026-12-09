# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased] - v3.0.0 (Breaking Changes)
### :warning: Upgrade Notes
- **Minimum Version Bump:** Requires Terraform `>= 1.10.0` and `hashicorp/aws >= 6.29.0` (needed for `region` and IPv6 IPAM support).
- **`single_nat_gateway = true` with `nat_gateway_enabled = false`:** Previously still created 1 NAT Gateway, 1 EIP, and 1 shared private route table. Now creates 0 NAT Gateways/EIPs and 1 private route table per AZ. Existing stacks using this combination will plan to destroy the NAT/EIP and create N-1 private route tables.
- **`single_nat_gateway = true` with `type = "public"`:** Previously created a NAT Gateway; now creates none.
- **`*_subnet_ipv6_native = true` with `enable_ipv6 = false`:** Previously silently fell back to IPv4; now fails variable validation.

## [2.0.0] - 2023-07-31
### :sparkles: New Features
- [`ed62101`](https://github.com/clouddrove/terraform-aws-subnet/commit/ed62101280c6bbfa96b559926070a6c519f3dd44) - updated tfsec.yml file *(commit by [@vibhutigoyal](https://github.com/vibhutigoyal))*
- [`f5c930b`](https://github.com/clouddrove/terraform-aws-subnet/commit/f5c930bd72698b38d4a97e390214a3e458a99a30) - updated changelog.yml name *(commit by [@vibhutigoyal](https://github.com/vibhutigoyal))*
- [`6943d39`](https://github.com/clouddrove/terraform-aws-subnet/commit/6943d3926850e73e9e654c5fd5843805cd6ce1d4) - updated changelog.yml name and file *(commit by [@vibhutigoyal](https://github.com/vibhutigoyal))*
- [`886f047`](https://github.com/clouddrove/terraform-aws-subnet/commit/886f047b6424edf8a6a3272cc2525525c8a28547) - add deepsource & added assignees,reviewer in dependabot *(commit by [@Tanveer143s](https://github.com/Tanveer143s))*
- [`d4b3fd2`](https://github.com/clouddrove/terraform-aws-subnet/commit/d4b3fd20bcde645b3be80f347733af6ef372c952) - update resource and readme.yaml *(PR [#43](https://github.com/clouddrove/terraform-aws-subnet/pull/43) by [@theprashantyadav](https://github.com/theprashantyadav))*
- [`1507dff`](https://github.com/clouddrove/terraform-aws-subnet/commit/1507dff94f17909e1db7682b26fadd27f52db646) - added vpc endpoint resource *(commit by [@vibhutigoyal](https://github.com/vibhutigoyal))*
- [`ca930b6`](https://github.com/clouddrove/terraform-aws-subnet/commit/ca930b6dd3784dc9348f42eaf2894374a3f00504) - enabled vpc endpoint *(commit by [@vibhutigoyal](https://github.com/vibhutigoyal))*
- [`4c0a0c4`](https://github.com/clouddrove/terraform-aws-subnet/commit/4c0a0c46afc3c36caa73f51fa9f58a45f8b93ee2) - enabled vpc endpoint *(commit by [@vibhutigoyal](https://github.com/vibhutigoyal))*
- [`0e7ffe2`](https://github.com/clouddrove/terraform-aws-subnet/commit/0e7ffe23bbe449290fb3bf76492caa2e4e27b670) - enabled vpc endpoint *(commit by [@vibhutigoyal](https://github.com/vibhutigoyal))*
- [`00e7638`](https://github.com/clouddrove/terraform-aws-subnet/commit/00e7638282fe3c4ad67c0b2107073ac96ed22894) - enabled vpc endpoint *(commit by [@vibhutigoyal](https://github.com/vibhutigoyal))*
- [`5dabff5`](https://github.com/clouddrove/terraform-aws-subnet/commit/5dabff5a1d8b78083ba6ae5caa02a0aad6435fa5) - enabled vpc endpoint *(commit by [@vibhutigoyal](https://github.com/vibhutigoyal))*
- [`d9ef25a`](https://github.com/clouddrove/terraform-aws-subnet/commit/d9ef25ae379ab57b4924b7ea07341c414c47311d) - enabled vpc endpoint *(commit by [@vibhutigoyal](https://github.com/vibhutigoyal))*
- [`9fe72e8`](https://github.com/clouddrove/terraform-aws-subnet/commit/9fe72e86806c1bad2e7bf5a7271b148592277c3c) - enabled vpc endpoint *(commit by [@vibhutigoyal](https://github.com/vibhutigoyal))*
- [`b824573`](https://github.com/clouddrove/terraform-aws-subnet/commit/b82457373507077e42bde6ef3951d5038930859a) - enabled vpc endpoint *(commit by [@vibhutigoyal](https://github.com/vibhutigoyal))*
- [`ae8e7aa`](https://github.com/clouddrove/terraform-aws-subnet/commit/ae8e7aace667ec5eb808e5ef4482efe151db6fe7) - added github action files and endpoint policy *(commit by [@anmolnagpal](https://github.com/anmolnagpal))*
- [`fc053bf`](https://github.com/clouddrove/terraform-aws-subnet/commit/fc053bfbbb136d0d13f91ba220983d6abc772f28) - added github action files and endpoint policy *(commit by [@anmolnagpal](https://github.com/anmolnagpal))*

### :bug: Bug Fixes
- [`bb20e60`](https://github.com/clouddrove/terraform-aws-subnet/commit/bb20e6059326f5ae1b7b9cc112fc7d71096ce1a5) - Fixed Readme.yaml & Versions.tf *(PR [#50](https://github.com/clouddrove/terraform-aws-subnet/pull/50) by [@13archit](https://github.com/13archit))*


## [v1.3.0] - 2022-12-30
### :bug: Bug Fixes
- [`f57c04e`](https://github.com/clouddrove/terraform-aws-subnet/commit/f57c04eeea83e0b99c58db9c9f59cda34a74f729) - update workflows.


## [v1.0.1] - 2022-06-15
### :bug: Bug Fixes
- [`e918491`](https://github.com/clouddrove/terraform-aws-subnet/commit/e918491dd7adfa4a5a31b41722db8dafbcf71225) - update terraform letest version and fix github-action
- [`2849368`](https://github.com/clouddrove/terraform-aws-subnet/commit/2849368baca6a203505f5ce4b073f3bcd8071cad) - fix labels tag

## [v0.15.3] - 2022-03-21
### :bug: Bug Fixes
- [`26d5faa`](https://github.com/clouddrove/terraform-aws-subnet/commit/26d5faafedbf21ef23890dd6a4eca5e570b360b1) - fix readme
- [`4b3c2e1`](https://github.com/clouddrove/terraform-aws-subnet/commit/4b3c2e122cff06807794fa2757d7781593f15c6a) - update version
- [`b29bbe8`](https://github.com/clouddrove/terraform-aws-subnet/commit/b29bbe8066b4194e254c5ffcc0cdbec68b8486ad) - update githubaction


## [v0.15.2] - 2022-02-11
### :sparkles: New Features
- [`58693eb`](https://github.com/clouddrove/terraform-aws-subnet/commit/fa64f3b2d9dd28bccc8a152cd1bd1c388e1bfe9b) - create new variables


## [v0.15.1] - 2021-06-30
### :bug: Bug Fixes
- [`54c4537`](https://github.com/clouddrove/terraform-aws-subnet/commit/54c4537fe8ec5fb5b369233097317a0add999c40) - value updated
- [`109282e`](https://github.com/clouddrove/terraform-aws-subnet/commit/109282e8e905a59a7bb06c62eab00ae18849206c) - acl output added
- [`294bdf0`](https://github.com/clouddrove/terraform-aws-subnet/commit/294bdf08cd11e5ef26525c188d48a54822d4c3fc) - fix terratest


## [v0.15.0] - 2021-06-17
### :bug: Bug Fixes
- [`883dc4b`](https://github.com/clouddrove/terraform-aws-subnet/commit/883dc4ba3a54ea1e3f20f769d658b1daa19dab73) - added tag type
- [`9e5334d`](https://github.com/clouddrove/terraform-aws-subnet/commit/9e5334db6d8752f5df75e9e3ee7b73ee8e1d9857) - update githuab action
- [`ae4deda`](https://github.com/clouddrove/terraform-aws-subnet/commit/ae4deda6ca0205b3a4cc0ac2081d224b87b25b63) - fixing example
- [`fe829bc`](https://github.com/clouddrove/terraform-aws-subnet/commit/fe829bc5aa8c5f461b7aba6eef0da5fc0bbbbb3c) - bug fix for single nat gateway
- [`d808696`](https://github.com/clouddrove/terraform-aws-subnet/commit/d808696f8b9af92aca447c34815c16442993b7d8) - added support of single nat gateway


## [v0.14.0] - 2021-05-10
### :bug: Bug Fixes
- [`9c7d778`](https://github.com/clouddrove/terraform-aws-subnet/commit/9c7d778f920dac5323a67970f04b1bf631710fc9) - update labels module
- [`014aa66`](https://github.com/clouddrove/terraform-aws-subnet/commit/014aa66022406cae4403a730deba56a6724ffce2) - update module tags
- [`7b94599`](https://github.com/clouddrove/terraform-aws-subnet/commit/7b94599592874f3d391db359076ec36fa95d1c77) - Update variables.tf
- [`36130dc`](https://github.com/clouddrove/terraform-aws-subnet/commit/36130dc4ee284392f0144c9f02aa417eaa97) - fix github conflicts
- [`f930c3e`](https://github.com/clouddrove/terraform-aws-subnet/commit/f930c3e1ebfbf198eeb75c1c1637fa0a33d339a4) - added support of 0.15


## [v0.12.11] - 2021-01-30

## [v0.12.10] - 2020-10-17

## [v0.12.9] - 2020-11-26

## [v0.13.0] - 2020-10-21
### :bug: Bug Fixes
- [`9534ae4`](https://github.com/clouddrove/terraform-aws-subnet/commit/9534ae4c27d4e5d8abfb9ce93359dab4b07dd323) - upgrade to 0.14
- [`161a7c6`](https://github.com/clouddrove/terraform-aws-subnet/commit/161a7c60e2c27d23511cc01920a967881dbfc23e) - fix module with custom subnet CIDRs
- [`0d852c9`](https://github.com/clouddrove/terraform-aws-subnet/commit/4ec6878eb4314c09f0717fdd2feff91741942d34) - fix little issues



## [v0.12.8] - 2020-09-04
### :bug: Bug Fixes
- [`6536795`](https://github.com/clouddrove/terraform-aws-subnet/commit/6536795da7558e26aae7c0871af6a89b32a604ab) - update terratest pipeline
- [`aaaa9c7`](https://github.com/clouddrove/terraform-aws-subnet/commit/aaaa9c7a8324a287450a2c0b4565a6486fddeb5e) - Upgrade terraform version to 0.13.0
- [`4e67655`](https://github.com/clouddrove/terraform-aws-subnet/commit/4e6765541728b2153b518afae54942bfa5052626) - update pre-commit & terraform version


## [v0.12.7] - 2020-06-25
### :bug: Bug Fixes
- [`3296a53`](https://github.com/clouddrove/terraform-aws-subnet/commit/3296a53bfdf597a81666472d5c48b4b9b7b69d90) - add new variable


## [v0.12.6] - 2020-04-30
### :bug: Bug Fixes
- [`685d4ba`](https://github.com/clouddrove/terraform-aws-subnet/commit/685d4ba03877f220fc897164f1e78752ba48ff53) - update readme
- [`854b807`](https://github.com/clouddrove/terraform-aws-subnet/commit/854b8077c5d0c04c3dd0c316300f7670aa1d4f5b) - Added IPV6


## [v0.12.5] - 2020-04-25
### :bug: Bug Fixes
- [`ee365a1`](https://github.com/clouddrove/terraform-aws-subnet/commit/ee365a1540c9200f95d824c1f15f8a53d4eed285) - add managedby in public subnet labels
- [`fdc75b9`](https://github.com/clouddrove/terraform-aws-subnet/commit/fdc75b9967cf69fad743a919a3ac891ddab9c83e) - Updated main.tf


## [v0.12.4] - 2019-12-27
### :bug: Bug Fixes
- [`9d33de2`](https://github.com/clouddrove/terraform-aws-subnet/commit/9d33de228e9da74ebce756e09d2fe446f0e40ccc) - fix labels managedby variables


## [v0.12.3] - 2019-11-05
### :bug: Bug Fixes
- [`bd9cad4`](https://github.com/clouddrove/terraform-aws-subnet/commit/bd9cad43e3e94133c530e0da0594915f347bda74) - fix the tags of route table, nat gateway, and EIP


## [v0.12.2] - 2019-09-14
### :bug: Bug Fixes
- [`5c5fd8f`](https://github.com/clouddrove/terraform-aws-subnet/commit/5c5fd8f098ed62d2c369e200a1e38ae79c0a1600) - Update main.tf
- [`5e266c4`](https://github.com/clouddrove/terraform-aws-subnet/commit/5e266c43a0ab0ff8484ca8735a51ccaba8170459) - update tags


## [v0.12.1] - 2019-09-05
### :bug: Bug Fixes
- [`3a642cf`](https://github.com/clouddrove/terraform-aws-subnet/commit/3a642cfa8b38e06e4218f3c8da27e83ecd252024) - fix the tags for eks


## [v0.12.1] - 2019-09-05
### :bug: Bug Fixes
- [`3a642cf`](https://github.com/clouddrove/terraform-aws-subnet/commit/3a642cfa8b38e06e4218f3c8da27e83ecd252024) - fix the tags for eks


## [v0.12.0] - 2019-08-12
### :bug: Bug Fixes
- [`6eb3fb2`](https://github.com/clouddrove/terraform-aws-subnet/commit/6eb3fb2249a7492e657bce57e77f9b01639c8291) - update url


## [v0.11.0] - 2019-08-12
### :bug: Bug Fixes
- [`86a45c2`](https://github.com/clouddrove/terraform-aws-subnet/commit/86a45c23b9d0cde0e118d9726482b15355941468) - terraform 0.12.0


[v0.11.0]: https://github.com/clouddrove/terraform-aws-subnet/compare/0.11.0...master
[v0.12.0]: https://github.com/clouddrove/terraform-aws-subnet/compare/0.11.0...0.12.0
[v0.12.1]: https://github.com/clouddrove/terraform-aws-subnet/compare/0.12.0...0.12.1
[v0.12.2]: https://github.com/clouddrove/terraform-aws-subnet/compare/0.12.1...0.12.2
[v0.12.3]: https://github.com/clouddrove/terraform-aws-subnet/compare/0.12.2...0.12.3
[v0.12.4]: https://github.com/clouddrove/terraform-aws-subnet/compare/0.12.3...0.12.4
[v0.12.5]: https://github.com/clouddrove/terraform-aws-subnet/compare/0.12.4...0.12.5
[v0.12.6]: https://github.com/clouddrove/terraform-aws-subnet/compare/0.12.5...0.12.6
[v0.12.7]: https://github.com/clouddrove/terraform-aws-subnet/compare/0.12.6...0.12.7
[v0.12.8]: https://github.com/clouddrove/terraform-aws-subnet/compare/0.12.7...0.12.8
[v0.13.0]: https://github.com/clouddrove/terraform-aws-subnet/compare/0.12.8...v0.13.0
[v0.12.9]: https://github.com/clouddrove/terraform-aws-subnet/compare/v0.13.0...v0.12.9
[v0.12.10]: https://github.com/clouddrove/terraform-aws-subnet/compare/v0.12.9...v0.12.10
[v0.12.11]: https://github.com/clouddrove/terraform-aws-subnet/compare/v0.12.10...v0.12.11
[v0.14.0]: https://github.com/clouddrove/terraform-aws-subnet/compare/v0.12.11...v0.14.0
[v0.15.0]: https://github.com/clouddrove/terraform-aws-subnet/compare/v0.14.0...v0.15.0
[v0.15.1]: https://github.com/clouddrove/terraform-aws-subnet/compare/v0.15.0...v0.15.1
[v0.15.2]: https://github.com/clouddrove/terraform-aws-subnet/compare/v0.15.1...v0.15.2
[v0.15.3]: https://github.com/clouddrove/terraform-aws-subnet/compare/v0.15.2...v0.15.3
[v1.0.1]: https://github.com/clouddrove/terraform-aws-subnet/compare/v0.15.3...v1.0.1
[v1.3.0]: https://github.com/clouddrove/terraform-aws-subnet/compare/v1.0.1...v1.3.0
[2.0.0]: https://github.com/clouddrove/terraform-aws-subnet/compare/1.3.0...2.0.0