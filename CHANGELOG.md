# Changelog

[![SemVer 2.0.0][📌semver-img]][📌semver] [![Keep-A-Changelog 1.0.0][📗keep-changelog-img]][📗keep-changelog]

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog][📗keep-changelog],
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html),
and [yes][📌major-versions-not-sacred], platform and engine support are part of the [public API][📌semver-breaking].
Please file a bug if you notice a violation of semantic versioning.

[📌semver]: https://semver.org/spec/v2.0.0.html
[📌semver-img]: https://img.shields.io/badge/semver-2.0.0-FFDD67.svg?style=flat
[📌semver-breaking]: https://github.com/semver/semver/issues/716#issuecomment-869336139
[📌major-versions-not-sacred]: https://tom.preston-werner.com/2022/05/23/major-version-numbers-are-not-sacred.html
[📗keep-changelog]: https://keepachangelog.com/en/1.0.0/
[📗keep-changelog-img]: https://img.shields.io/badge/keep--a--changelog-1.0.0-FFDD67.svg?style=flat

## [Unreleased]

### Added

- kettle-jem-template-20261206-002 - New optional `templates.include` / `templates.exclude` config keys layer durable per-project deviations over the template profile's default entries; both are re-applied on every templating run. Typical use: monorepos that lint at the root can exclude member RuboCop configs (`exclude: [.rubocop, .rubocop.yml, .rubocop_rspec.yml]`) without the profile sync restoring them.

### Changed

- [kc] kettle-jem/template: updated 35 project files since the last release:
  - code and tests (2)
  - dependencies (22)
  - documentation (2)
  - other (6)
  - workflows (3)

- kettle-jem-template-20261206-001 - The modular templating Gemfile now admits `tree_sitter_language_pack` 2.x
  (default requirements `"< 3", ">= 1.16.2"`, was `"~> 1.16", ">= 1.16.2"`), so bundles resolve the TSLP 2.0 alef-generated native binding; TSLP 2.0 requires Ruby >= 3.3, so older Rubies keep resolving 1.x.
- kettle-jem-template-20261207-001 - Documented the changelog and release policy in `AGENTS.md`: user-facing changes require an `## [Unreleased]` entry in `CHANGELOG.md` in the same PR (added via `bundle exec kettle-changelog --add-unreleased-entry`, the only approved method), purely internal changes need no entry, and no release should be proposed or cut when `## [Unreleased]` is empty.
- kettle-jem-template-20261210-003 - Gated `.github/workflows/platforms.yml` pull requests (macOS and Windows) on branch names (`platforms/*`, `macos/*`, `windows/*`, `feature/release*`) or `Release ` PR titles — matching JRuby and TruffleRuby workflows — and documented the branch conventions in `CONTRIBUTING.md`.

- kettle-jem-template-20261212-003 - Update the generated Discord notifier workflow to pin sarisia/actions-status-discord v1.17.0.

### Deprecated

### Removed

### Fixed

- kettle-jem-template-20261207-002 - Direct-sibling dependency blocks in generated `Gemfile`s indent the nomono bootstrap consistently with the enclosing `if` block; previously only its first line inherited indentation and the rest rendered flush-left, producing `Layout/IndentationConsistency` and `Layout/CommentIndentation` findings.

- kettle-jem-template-20261207-003 - Generated `gemfiles/modular/templating.gemfile` aligns the TSLP requirement branch with the project layout style (indented bodies, aligned `else`/`end`, no space inside hash braces).

- kettle-jem-template-20261207-004 - Generated `gemfiles/modular/style_local.gemfile` no longer ends its `local_gem_requirements` hash with a trailing comma (`Style/TrailingCommaInHashLiteral`).

- kettle-jem-template-20261207-005 - Generated `.simplecov` uses `SimpleCov::Configuration.method_defined?(:cover)`, satisfying RuboCop's `Style/ModuleMemberExistenceCheck`.

- kettle-jem-template-20261209-001 - Materialized every Ruby-series bucket and transitive modular gemfile referenced by static modular loaders (`gemfiles/modular/x_std_libs.gemfile`, `gemfiles/modular/rspec.gemfile`, `gemfiles/modular/runtime_heads.gemfile`, etc.), preventing Dependabot `dependency_file_not_found` errors on static `eval_gemfile` scans.

- kettle-jem-template-20261210-001 - Updated `.github/workflows/perf.yml` to pass HEAD's exact version-file Ruby (`steps.baseline.outputs.head_ruby`) to `setup-ruby-flash`, preventing Duel `c.ruby = :version_file` mismatches from floating minor caches or `mise.toml` task lines.

- kettle-jem-template-20261210-002 - Generated env-switched direct-sibling `eval_nomono_gems` wiring into `Appraisal.root.gemfile` (guarded by `!respond_to?(:generator_only)` so Appraisal2 skips it), allowing Bundler updates on `Appraisal.root.gemfile` to resolve unreleased sibling gems when `<FAMILY>_DEV` is set.

- kettle-jem-template-20261212-001 - License links in generated `LICENSE.md` and `README.md` percent-encode spaces in license file names (e.g. `Apache%20Software%20License%202.0.md`); raw spaces made the link target an invalid URI and crashed `rake yard` via `yard-relative_markdown_links`.

- kettle-jem-template-20261212-002 - The generated gemspec packages the RBS signature at `sig/<entrypoint_require>.rbs`, the path kettle-jem writes it to; gems whose name differs from their entrypoint (e.g. `ruby-openid` -> `openid`) no longer silently drop the signature from the package.

- kettle-jem-template-20261212-004 - Refresh the appraisal-root lockfile after templating changes direct sibling wiring so release tooling can find the locked nomono bootstrap gem.

- kettle-jem-template-20261212-005 - Generated `Appraisal.root.gemfile` now declares `gem "nomono"` outside the env-gated direct-sibling block (guarded by `!respond_to?(:generator_only)` and skipped below Ruby 3.2, nomono's own floor), so Bundler keeps nomono registry-locked in `Appraisal.root.gemfile.lock` across rewrites in every env while old-Ruby compatibility lanes can still bundle; previously the first plain-env `bundle` run dropped it and release bootstrap isolation failed with `Cannot isolate Gemfile bootstrap "nomono"`.

- kettle-jem-template-20261212-006 - Generated `Appraisal.root.gemfile` loads `gemfiles/modular/templating.gemfile` under plain Bundler (`bundle check`/`install`/`update`) when `K_JEM_TEMPLATING=true` or `STRUCTUREDMERGE_DEV` is set, not only inside `generator_only`, so unreleased StructuredMerge siblings resolve outside Appraisal generation.

- kettle-jem-template-20261213-001 - `.gitignore` no longer ignores the main `Gemfile.lock`: templating removes legacy `Gemfile.lock`, `/Gemfile.lock`, and `**/Gemfile.lock` rules, because the lockfile must be committed.

- kettle-jem-template-20261213-002 - Direct-sibling Gemfile wiring now covers sibling gems checked out in a directory with a different name (for example the `ruby-openid` gem in `ruby-openid2/`), passing nomono a `subdirs:` map, so the family `*_DEV` variable resolves them locally.

### Security

## [3.2.9] - 2026-12-06

- TAG: [v3.2.9][3.2.9t]
- COVERAGE: 91.00% -- 940/1033 lines in 29 files
- BRANCH COVERAGE: 79.07% -- 204/258 branches in 29 files
- 43.78% documented

### Changed

- Speed up JRuby acceptance specs by passing `--dev` in `JRUBY_OPTS` for short-lived child subprocesses and skipping redundant CLI flag-permutation acceptance examples on JRuby (retaining representative install/update paths).

- [kc] kettle-jem/template: updated 45 project files since the last release:
  - code and tests (2)
  - dependencies (20)
  - other (3)
  - workflows (20)

- kettle-jem-template-20261204-002 - Gated the `AGENTS.md` `autoload` loading
  guidance on Ruby `>= 3.2` (and single-threaded CLIs), recommending eager `require_relative` (`require` on `< 1.9.2`) for multi-threaded `< 3.2` or TruffleRuby libraries.

### Fixed

- kettle-jem-template-20261204-003 - Replaced safe navigation (`spec&.version`) in `gemfiles/modular/style_local.gemfile` with Ruby 2.0-compatible guard clauses so RuboCop-LTS no longer reports `Lint/Syntax` errors on projects targeting Ruby < 2.3.

## [3.2.8] - 2026-12-04

- TAG: [v3.2.8][3.2.8t]
- COVERAGE: 91.00% -- 940/1033 lines in 29 files
- BRANCH COVERAGE: 79.07% -- 204/258 branches in 29 files
- 43.78% documented

### Changed

- [kc] kettle-jem/template: updated 24 project files since the last release:
  - code and tests (2)
  - dependencies (18)
  - documentation (1)
  - other (3)

- kettle-jem-template-20261204-001 - Documented the `autoload` library-loading
  convention and the `kettle-jem`-managed `version.rb` `require_relative` exception in `AGENTS.md`.

## [3.2.7] - 2026-12-04

- TAG: [v3.2.7][3.2.7t]
- COVERAGE: 91.00% -- 940/1033 lines in 29 files
- BRANCH COVERAGE: 79.07% -- 204/258 branches in 29 files
- 43.78% documented

### Added

- kettle-jem-template-20261025-001 - Duel performance regression guards: the
  Perf workflow compares each pull request, each push to main, and, on a
  schedule, the last release, and `rake duel` compares local changes, with
  the benchmarks in `duel/`.

### Changed

- [kc] kettle-jem/template: updated 99 project files since the last release:
  - code and tests (3)
  - configuration (2)
  - dependencies (45)
  - documentation (3)
  - other (12)
  - workflows (34)

- kettle-jem-template-20261203-002 - Updated `CODE_OF_CONDUCT.md` and README
  badges from Contributor Covenant 2.1 to Contributor Covenant 3.0.
- kettle-jem-template-20261203-004 - Development Gemfiles now pass
  `relative_paths: true` to `nomono` (`>= 1.1.20`) so sibling `Gemfile.lock`
  PATH remotes stay relative and checkout-independent.
- kettle-jem-template-20261203-006 - Trimmed generated `AGENTS.md` to ~4k
  characters by removing duplicate sections, a hardcoded local path, and
  IDE-specific tool names.
- kettle-jem-template-20261203-007 - Split non-Linux CI lanes (macOS and
  Windows) out of `.github/workflows/current.yml` into `.github/workflows/platforms.yml`
  (with `fail-fast: false` and `Jitujoshi71/soft-fail`) so macOS runner starvation does not turn the Current MRI badge red.

### Removed

- kettle-jem-template-20261203-005 - Removed retired Tidelift funding links
  and badges; `SECURITY.md` now directs vulnerability reports to GitHub Private
  Vulnerability Reporting.

## [3.2.6] - 2026-10-21

- TAG: [v3.2.6][3.2.6t]
- COVERAGE: 91.00% -- 940/1033 lines in 29 files
- BRANCH COVERAGE: 79.07% -- 204/258 branches in 29 files
- 43.78% documented

### Changed

- [kc] kettle-jem/prepare: updated 20 project files:
  - configuration (1)
  - dependencies (19)

- [kc] kettle-jem/template: updated 38 project files:
  - code and tests (2)
  - dependencies (2)
  - documentation (2)
  - other (1)
  - workflows (31)

## [3.2.5] - 2026-09-29

- TAG: [v3.2.5][3.2.5t]
- COVERAGE: 91.00% -- 940/1033 lines in 29 files
- BRANCH COVERAGE: 79.07% -- 204/258 branches in 29 files
- 43.78% documented

### Added

- kettle-jem-template-20260913-001 - Templating now also surfaces a review
  entry in `dependency_conflicts.resolve` when a direct development
  dependency doesn't support one or more of this project's declared
  `engines:` and has no template-managed modular home (e.g. `sqlite3` on
  `jruby`). Review each entry and pick a resolution per the project's own
  engine support needs.

### Changed

- [kc] kettle-jem/prepare: updated 60 project files:
  - dependencies (60)
- [kc] kettle-jem/template: updated 73 project files:
  - code and tests (7)
  - dependencies (2)
  - other (4)
  - workflows (60)

### Fixed

- Use argument-vector execution for internal Bundler and RubyGems probes so locked appraisals work on Windows.

- Launch locked Bundler subprocesses with argument-safe invocation on Windows.

- Run acceptance subprocesses with argument-safe, platform-independent environment handling.

- Keep Bundler check, install, and path configuration commands as argument vectors on Windows.

- Skip the style-only RuboCop toolchain in the Ruby 3.2 appraisal bundle.

## [3.2.4] - 2026-09-11

- TAG: [v3.2.4][3.2.4t]
- COVERAGE: 90.86% -- 915/1007 lines in 29 files
- BRANCH COVERAGE: 77.73% -- 185/238 branches in 29 files
- 43.78% documented

### Changed

- [kc] kettle-jem/template: updated 23 project files:
  - code and tests (2)
  - dependencies (18)
  - other (1)
  - workflows (2)

- [kc] kettle-jem/prepare: updated 20 project files:
  - code and tests (1)
  - dependencies (19)

### Fixed

- Keep TruffleRuby 22.3 CI on the supported non-acceptance spec set.

- Limit TruffleRuby 23.0 CI to the supported non-acceptance spec set while investigating appraisal worker liveness.

- Restore Ruby-compatible hash syntax in the version coverage spec.

## [3.2.3] - 2026-08-29

- TAG: [v3.2.3][3.2.3t]
- COVERAGE: 90.86% -- 915/1007 lines in 29 files
- BRANCH COVERAGE: 77.73% -- 185/238 branches in 29 files
- 43.78% documented

### Changed

- [kc] kettle-jem/prepare: updated 81 project files:
  - configuration (1)
  - dependencies (77)
  - other (3)

- [kc] kettle-jem/template: updated 20 project files:
  - code and tests (10)
  - dependencies (3)
  - documentation (3)
  - other (3)
  - workflows (1)

- [kc] acceptance-shared-bundler-cache: Acceptance fixtures now reuse Bundler's shared user cache while keeping project-specific Bundler state isolated, avoiding redundant compact-index downloads in parallel runs.

### Fixed

- [kc] fixture-gem-home-isolation: Restore GEM_HOME after fixture gem builds so later tests and generated Gemfile transforms retain the selected Bundler environment.

- Prevent GEM_HOME restoration tests from leaking their sentinel path into later parallel examples.

- Isolate every RSpec example's environment so fixture and Bundler setup cannot leak between parallel examples.

## [3.2.2] - 2026-08-06

- TAG: [v3.2.2][3.2.2t]
- COVERAGE: 90.86% -- 915/1007 lines in 29 files
- BRANCH COVERAGE: 77.73% -- 185/238 branches in 29 files
- 43.78% documented

### Fixed

- Exclude Bundler acceptance fixtures from the experimental TruffleRuby 22.3 workflow because that runtime crashes while parsing fixture Gemfiles.

## [3.2.1] - 2026-08-06

- TAG: [v3.2.1][3.2.1t]
- COVERAGE: 90.86% -- 915/1007 lines in 29 files
- BRANCH COVERAGE: 77.73% -- 185/238 branches in 29 files
- 43.78% documented

### Added

- kettle-jem-template-20260720-005 - README Support & Community links now
  include RubyForum.
- kettle-jem-template-20260726-001 - Projects now include YARD lint
  configuration and documentation dependencies so documentation issues fail
  before generated docs are refreshed.
- kettle-jem-template-20260727-001 - Spec harness documentation now lists the
  RSpec helpers provided by `kettle-test`.
- kettle-jem-template-20260729-005 - Gemspec metadata now publishes this
  project's RubyForum tag as `mailing_list_uri`, and support docs link to the
  tagged RubyForum community alongside Discord.

### Changed

- The `appraisal` executable now supports `-v` / `--version` and prints a
  standard startup header on normal runs.

- kettle-jem-template-20260720-002 - Development Gemfiles now use the released
  `tree_sitter_language_pack` gem 1.13.3 or newer by default.
- kettle-jem-template-20260725-002 - Version specs now use `anonymous_loader` to
  cover `version.rb` without redefining constants, or are removed when version
  specs are not managed for the project.
- kettle-jem-template-20260728-001 - Generated Ruby workflows now use clearer
  setup-ruby-flash planning and can prepare appraisal-only jobs without
  installing the main Gemfile bundle.
- kettle-jem-template-20260801-001 - Generated README gem dashboard links now
  use ClickGems instead of BestGems.

### Fixed

- kettle-jem-template-20260720-003 - StructuredMerge Git diff driver config now
  uses the installed `smorg-rb` driver command.
- kettle-jem-template-20260725-001 - Release pull request branches beginning
  with `feature/release` now run JRuby and TruffleRuby workflows.
- kettle-jem-template-20260726-002 - Generated version files now document their
  version namespace and constants, reducing warning-only YARD lint output.
- kettle-jem-template-20260726-003 - Coverage upload steps now treat Coveralls,
  QLTY, and Codecov as optional, so provider outages do not fail CI when local
  coverage thresholds still pass.
- kettle-jem-template-20260728-002 - Generated RuboCop configs now ignore the
  same `gemfiles/vendor/bundle` tree as `.gitignore`, so vendored dependency
  installs are not reported as project lint debt.
- kettle-jem-template-20260728-003 - Generated dep-heads workflows now run
  TruffleRuby jobs with current RubyGems and Bundler, avoiding setup failures
  before the test suite starts.
- kettle-jem-template-20260728-004 - Generated dep-heads workflows now use the
  setup-ruby Bundler install path for direct appraisal Gemfiles, avoiding rv
  lockfile parser failures on Git and path dependencies.
- kettle-jem-template-20260728-005 - VersionGem bootstrap now creates the
  missing canonical version spec when a project only has shim namespace version
  specs.
- kettle-jem-template-20260729-001 - Generated JRuby 9.4 workflows now use the
  legacy manual bundle install path, avoiding setup-time Bundler full-index
  failures against `gem.coop`.
- kettle-jem-template-20260729-003 - Old-Ruby gems below the VersionGem runtime
  floor now get managed minimal `version.rb` files and anonymous-loader version
  specs without adding `version_gem`.
- kettle-jem-template-20260730-001 - Gemspec package file enumeration now runs
  relative to the gemspec directory, so release package contents stay correct
  even when the gemspec is loaded from another working directory.

- Restore the package version loader to the implementation namespace after incorrect template-generated version artifacts.

- kettle-jem-template-20260801-002 - Generated RSpec helpers now normalize
  managed configuration block bindings structurally, preventing mixed block
  parameter names from producing invalid configuration after a merge.
- kettle-jem-template-20260801-003 - Generated project metadata and
  documentation now normalize configured underscore hostnames to valid
  hyphenated hostnames.
- kettle-jem-template-20260801-004 - Generated organization README logos now
  use GitHub's stable organization avatar endpoint instead of assuming a
  matching Galtzo-hosted asset exists.

- kettle-jem-template-20260802-001 - Devcontainer JSON files now merge as JSONC,
  preserving comments and trailing commas during template updates.

- Ruby compatibility workflows now pin the setup-ruby-flash revision that supports the configured compatibility bundle input.

- Pin Appraisal subprocess Bundler commands to the version recorded in each appraisal lockfile.

- Clear Bundler load paths before switching appraisal subprocesses to a locked Bundler version.

- Skip unsupported-engine bundler setup before acceptance-test fixtures are created.

- Acceptance fixture Bundler commands now invoke the selected Bundler executable on alternate Ruby engines.

- Acceptance fixture Bundler command rewriting now supports Ruby 2.4.

- Acceptance test fixture setup now preserves RubyGems default Gem.dir in GEM_PATH for Bundler resolution.

## [3.2.0] - 2026-07-18

- TAG: [v3.2.0][3.2.0t]
- COVERAGE: 91.00% -- 910/1000 lines in 29 files
- BRANCH COVERAGE: 77.54% -- 183/236 branches in 29 files
- 42.33% documented

### Added

- `appraisal generate`, `install`, `update`, `generate-install`, and
  `generate-update` can now process appraisals in parallel with
  `--appraisal-jobs` / `-n`, or `APPRAISAL_JOBS`. Appraisal-level
  parallelism defaults to 2 workers; use `-n 1` to run serially. Bundler older
  than 2.1 falls back to serial processing.

### Changed

- Full dependency updates now run `bundle update --all` to avoid Bundler's
  deprecated implicit full-update form.
- Acceptance specs now opt into expensive dummy-gem and bundle fixture setup
  through metadata, and reuse a per-worker cached default fixture stage.
- Generated CI workflows now cache `.rspec_status` and pass it to
  `kettle-test` so `turbo_tests2` can balance workers with historical example
  timings.
- `generate-install` and `generate-update` now reuse the parsed Appraisals set
  for their generate and install/update phases.

- kettle-jem-template-20260716-002 - Generated gemspec manifests now ship fewer
  repository-only files by default to reduce downstream distro packaging churn.

### Fixed

- Appraisal command execution now checks whether the `bundle` executable can
  boot before falling back to RubyGems spec probing and Bundler installation,
  preserving TruffleRuby's engine-shipped Bundler in isolated subprocesses.
- Acceptance fixture Bundler selection now detects TruffleRuby's shipped
  Bundler without reusing a newer Bundler activated by the appraised suite.
- Acceptance fixture binstubs now pin the selected Bundler version before
  loading generated `bin/bundle` handoff code.
- Bundler-backed appraisal installs now set `BUNDLE_JOBS` explicitly so the
  configured Appraisal job count also controls Bundler's installer worker
  count in subprocesses.
- JRuby and TruffleRuby workflows now correctly skip ordinary pull request
  branches unless the branch targets `jruby/`, `truffleruby/`, or `engines/`.

## [3.1.4] - 2026-07-01

- TAG: [v3.1.4][3.1.4t]
- COVERAGE: 90.28% -- 827/916 lines in 29 files
- BRANCH COVERAGE: 79.31% -- 161/203 branches in 29 files
- 42.25% documented

### Changed

- Clarified README Bundler path caching guidance and removed hard paragraph
  wraps from prose.

### Removed

- Removed unused legacy root and fixture Gemfiles for Ruby 1.8, 2.0, and 2.1.

### Fixed

- Re-normalized templated Gemfiles to Ruby 1.8-compatible syntax after
  templating.
- Restored `GEM_HOME` after acceptance specs so generated fixture gems do not leak into later Bundler subprocesses.
- Stopped passing Bundler's deprecated `bundle install --path` flag when resolving Appraisal `--path` installs.
- Disabled `ruby/setup-ruby` Bundler caching in the JRuby 9.3 workflow and
  run a serial Bundler install to avoid legacy fallback index failures.

- Package configured license files in gem release file lists.

## [3.1.3] - 2026-06-22

- TAG: [v3.1.3][3.1.3t]
- COVERAGE: 90.21% -- 820/909 lines in 29 files
- BRANCH COVERAGE: 79.10% -- 159/201 branches in 29 files
- 42.25% documented

### Added

- Added support for JRuby 10.1 and TruffleRuby 34.0.

### Changed

- Retemplated project metadata and CI/development automation with `kettle-jem` v7.0.0.

### Fixed

- Updated local GemMine fixture workspace path wiring to use the migrated
  `kettle-dev` organization directory.

## [3.1.2] - 2026-06-11

- TAG: [v3.1.2][3.1.2t]
- COVERAGE: 90.21% -- 820/909 lines in 29 files
- BRANCH COVERAGE: 80.71% -- 159/197 branches in 29 files
- 42.25% documented

### Added

- Support for Bundlers cooldown feature (#31)
- Added released `gem_mine` fixture-scaffold dependency wiring for acceptance
  specs that need temporary throwaway gems.

### Fixed

- Cleaned up per-process scaffold roots after acceptance spec runs so generated
  dummy gem projects do not accumulate under `tmp/spec-process-*`.
- Isolated Git bare-repository config for acceptance specs so Bundler can use
  its per-process local git cache on machines with stricter global Git config.
- Corrected the gemspec public author email to use `floss@galtzo.com`.

## [3.1.1] - 2026-06-06

- TAG: [v3.1.1][3.1.1t]
- COVERAGE: 90.23% -- 822/911 lines in 29 files
- BRANCH COVERAGE: 80.51% -- 157/195 branches in 29 files
- 42.25% documented

### Added

- Added the `plugin` Appraisals DSL for generator-only companion gems that
  should be loaded while Appraisal2 generates gemfiles without being serialized
  into generated appraisal gemfiles.
- Added the `generator_only` root Gemfile DSL for dependencies that Bundler
  should install in the active generator bundle but Appraisal2 should not
  serialize into generated appraisal gemfiles.

## [3.1.0] - 2026-06-06

- TAG: [v3.1.0][3.1.0t]
- COVERAGE: 90.14% -- 814/903 lines in 29 files
- BRANCH COVERAGE: 80.00% -- 148/185 branches in 29 files
- 42.70% documented

### Added

- Added Appraisal lifecycle hooks, including `Appraisal.transform_gemfile`
  for plugins that need to normalize generated Appraisal gemfiles in memory
  before Appraisal2 writes them.
- Added explicit `generate-install` and `generate-update` CLI commands for
  workflows that need to regenerate Appraisal gemfiles before resolving them.
- Added named appraisal support for `generate`, `generate-install`, and
  `generate-update`.

### Changed

- Changed `install` and `update` to resolve existing Appraisal gemfiles without
  rewriting them, while still generating missing Appraisal gemfiles to preserve
  the basic install workflow.
- Updated the deprecated `rake appraisal:install` task to delegate to
  `appraisal generate-install`, preserving its historical generate-and-install
  behavior.

- Documented the Appraisal2 3.1.0 command lifecycle changes, named appraisal
  generation commands, and generated gemfile transform hooks in the README.

## [3.0.9] - 2026-06-05

- TAG: [v3.0.9][3.0.9t]
- COVERAGE: 89.69% -- 748/834 lines in 28 files
- BRANCH COVERAGE: 80.61% -- 133/165 branches in 28 files
- 42.69% documented

### Changed

- Raised the `version_gem` runtime dependency floor to `version_gem` >= 1.1.10.
- Updated local generated funding environment metadata to use the
  `appraisal-rb` OpenCollective handle.

## [3.0.8] - 2026-06-05

- TAG: [v3.0.8][3.0.8t]
- COVERAGE: 89.69% -- 748/834 lines in 28 files
- BRANCH COVERAGE: 80.61% -- 133/165 branches in 28 files
- 42.69% documented

### Fixed

- Fixed generated project metadata and README links to use the `appraisal-rb`
  organization derived from the gemspec homepage instead of `pboling`.
- Fixed acceptance test Bundler pinning so CI uses `BUNDLER_VERSION` instead of
  RubyGems `_version_` selector arguments that staged `bin/bundle` binstubs do
  not support.

## [3.0.7] - 2026-06-05

- TAG: [v3.0.7][3.0.7t]
- COVERAGE: 89.69% -- 748/834 lines in 28 files
- BRANCH COVERAGE: 80.61% -- 133/165 branches in 28 files
- 42.69% documented

### Added

- Added `Appraisal2::Version` / `Appraisal2::VERSION` constants backed by
  `version_gem`, including an RBS signature for the version namespace.
- Added appraisal and CI coverage for runtime dependency HEADs, templating
  self-tests, license scanning, Open Collective backer updates, and
  per-engine/per-version Ruby workflows.
- Added generated local-development support files, including `mise.toml`,
  `.env.local.example`, StructuredMerge git driver configuration, and refreshed
  contributor/operator guides.

### Changed

- Refreshed project automation and CI templates with the current `kettle-jem`
  template output.
- CI now runs appraisals through `Appraisal.root.gemfile`, installs each
  appraisal with retry handling, and uses `kettle-test` as the default test
  runner.
- Runtime dependency matrix handling now includes extracted stdlib gem
  appraisals for `erb`, `mutex_m`, and `stringio`, with version-specific
  stdlib gemfiles selected by the active Ruby version.
- Development tooling floors were refreshed, including `kettle-dev` 2.x,
  `kettle-test` 2.x, `kettle-soup-cover` 2.x, `gitmoji-regex` 2.x, current
  documentation gems, and `turbo_tests2` as the default test runner.
- Gem metadata now uses the generated `licenses` field, GitHub source,
  changelog, bug tracker, wiki, and funding URLs, and a generated version-gem
  loader in the gemspec.
- Documentation was refreshed for contributor setup, local environment
  variables, appraisal maintenance, test execution, RuboCop Gradual, Reek, and
  generated project automation.

### Removed

- Removed the Ruby 2.3 CI appraisal/workflow and replaced dashed Ruby workflow
  filenames with dotted Ruby-version workflow names.
- Removed the legacy CodeQL and Discord notifier workflows from the generated
  workflow set.

- Removed the stale duplicate Runtime Deps @ HEAD workflow that bypassed the
  generated `dep-heads` appraisal workflow.

### Fixed

- Fixed local `kettle-test` acceptance spec isolation so parallel workers use
  process-specific Bundler, gem build, and stage directories instead of
  deleting each other's temporary workspaces.

- Rendered generated `LICENSE.md` copyright notice lines as a Markdown list.

- Fixed appraisal install commands so lockfiles with `BUNDLED WITH` install and
  select that Bundler version instead of rewriting the lockfile with the parent
  process Bundler.
- Fixed local acceptance test isolation so `kettle-test` workers do not mix
  Bundler versions or share user-level installer cache state.
- Fixed JRuby 9.2 CI bootstrapping by installing RubyGems 3.3.27 and Bundler
  2.3.27 instead of using the default JRuby toolchain versions.
- Fixed CI failures by preserving Bundler-generated `bin/bundle` test binstubs
  instead of replacing them with custom bundle wrappers.
- Fixed Ruby 3.0 and 3.1 appraisal stdlib gemfiles so they do not load
  conflicting `erb` version constraints.
- Fixed TruffleRuby 23.1 CI bootstrapping by routing that workflow through the
  Ruby 3.2 appraisal Gemfile, which applies the `json` ceiling only on
  TruffleRuby 23.1, and by running the test command directly once that Gemfile
  is active.

## [3.0.6] - 2026-02-17

- TAG: [v3.0.6][3.0.6t]
- COVERAGE: 88.34% -- 727/823 lines in 27 files
- BRANCH COVERAGE: 76.05% -- 127/167 branches in 27 files
- 43.11% documented

### Added

- Test for bundler handling with pre-existing appraisal lockfiles
  - Added acceptance test that verifies appraisal correctly handles `gemfiles/*.gemfile.lock` files with `BUNDLED WITH` specified
  - Test validates that:
    - Appraisal gemfiles with pre-created lockfiles install correctly
    - Lockfiles preserve the `BUNDLED WITH` section reporting which bundler version was used
    - The bundler version in the lockfile is correctly maintained during installation
  - Note: Multi-version bundler switching in CI would require pre-installing multiple bundler versions; coverage is limited to lockfile preservation and environment handling.

### Fixed

- Restore bundler's automatic version switching for modern bundler versions (2.2+)
  - Bundler can detect and switch to the version specified in `Gemfile.lock` (or appraisal lockfiles) via `BUNDLED WITH`
  - Previously, `with_original_env` stripped all bundler-related variables, preventing bundler from detecting version mismatches and breaking test isolation
  - Now uses `with_bundler_env` with selective cleanup:
    - Starts from `Bundler.original_env` when available
    - Preserves critical bundler and isolation variables (for example: `BUNDLE_GEMFILE`, `BUNDLE_APP_CONFIG`, `BUNDLE_PATH`, `BUNDLE_USER_CACHE`)
    - Removes `BUNDLER_SETUP` and `BUNDLER_VERSION` activation markers
    - Removes `bundler/setup` from `RUBYOPT` to prevent auto-activation in subprocesses
    - Prevents `BUNDLE_LOCKFILE` lockfile pollution of subprocesses so per-gemfile lockfiles are created correctly
  - This approach:
    - Lets subprocess bundler start fresh and process the target gemfile cleanly
    - Preserves test isolation and prevents global config pollution
    - Enables committing appraisal lockfiles with specific bundler versions for stable, repeatable builds
  - This fix maintains backward compatibility with all bundler versions

## [3.0.5] - 2026-02-14

- TAG: [v3.0.5][3.0.5t]
- COVERAGE: 89.67% -- 703/784 lines in 27 files
- BRANCH COVERAGE: 82.99% -- 122/147 branches in 27 files
- 43.03% documented

### Added

- Documentation of `BUNDLE_PATH` for caching gems

### Fixed

- Restore support for `BUNDLE_PATH` environment variable which regressed in  `v3.0.3`
  - `BUNDLE_PATH` is explicitly preserved to support CI environments that rely on it for gem caching.

## [3.0.4] - 2026-02-10

- TAG: [v3.0.4][3.0.4t]
- COVERAGE: 89.67% -- 703/784 lines in 27 files
- BRANCH COVERAGE: 83.45% -- 121/145 branches in 27 files
- 43.03% documented

### Changed

- Documentation cleanup
- Fixed typos in docs

## [3.0.3] - 2026-02-07

- TAG: [v3.0.3][3.0.3t]
- COVERAGE: 89.67% -- 703/784 lines in 27 files
- BRANCH COVERAGE: 83.45% -- 121/145 branches in 27 files
- 43.03% documented

### Added

- New CLI specs for testing named appraisal commands with options
- Shared RSpec contexts for mocking gem managers (`BundlerAdapter` and `OreAdapter`) to facilitate faster unit testing

### Changed

- Improved documentation for using `install` and `update` commands with named appraisals and options
- Added examples showing correct command order: `appraisal <NAME> install --gem-manager=ore`
- Enhanced "Using Ore with Appraisal2" section with named appraisal examples
- Refactored `OreAdapter` to use the `Appraisal::Command` abstraction, unifying command execution across gem managers
- Enhanced `Appraisal::Command` with a `:skip_bundle_exec` option to support standalone executables like `ore`. When this option is enabled, `Command` now also skips `Bundler.with_original_env` wrapping and `ensure_bundler_is_available` checks, avoiding unnecessary Bundler overhead.
- Significantly optimized unit tests in `cli_spec.rb` and `appraisal_spec.rb` by using gem manager mocks, reducing execution time from seconds to milliseconds

### Fixed

- Removed `Dir.chdir` into `gemfiles/` directory before running `ore` commands.
- Improved robustness of acceptance tests in isolated environments, especially on Ruby HEAD.
  - Updated `setup_gem_path_for_local_install` to correctly include `TMP_GEM_ROOT` and more reliably detect the parent project's `vendor/bundle` gem directory.
  - Added a fallback to remote installation in `build_default_gemfile` if `bundle install --local` fails, preventing test failures when dependencies are missing from the local cache.
- Improved robustness against Bundler installation failures in CI, especially on Ruby HEAD.
  - `Appraisal::Command` and acceptance tests now only attempt to install Bundler if no version is currently available, avoiding unnecessary and potentially failing version-specific installations.
  - Removed aggressive Bundler version matching and "downgrading" logic that stripped prerelease suffixes.
- **BREAKING BUG FIX**: Fixed CLI to properly handle `install` and `update` commands when targeting a specific appraisal with options
  - Previously `appraisal <NAME> install --gem-manager=ore` would incorrectly try to run the Unix `install` command
  - Now correctly invokes the appraisal install/update methods with proper option parsing
  - Fixes error: `/usr/bin/install: unrecognized option '--gem-manager=ore'`
- Fixed argument parsing in CLI where repeated values could be mis-parsed as gem names instead of option values (e.g., `appraisal <NAME> update ore -g ore`).
- Improved shell-escaping handling in `Appraisal::Command` and updated acceptance tests to match the more robust output
- Standardized on `clean_name` (underscores) for gemfile paths across the test suite for consistency

## [3.0.2] - 2026-02-06

- TAG: [v3.0.2][3.0.2t]
- COVERAGE: 77.11% -- 603/782 lines in 27 files
- BRANCH COVERAGE: 83.96% -- 89/106 branches in 27 files
- 43.03% documented

### Added

- funding documentation
- Ruby version compatibility badges for v1.8 - v2.2, v3.4, v4.0
- Appraisal & CI workflow for ruby v3.4

## [3.0.1] - 2026-02-06

- TAG: [v3.0.1][3.0.1t]
- COVERAGE: 77.11% -- 603/782 lines in 27 files
- BRANCH COVERAGE: 83.96% -- 89/106 branches in 27 files
- 43.03% documented

### Added

- Support for [ore-light](https://github.com/contriboss/ore-light) as an alternative gem manager via `--gem-manager=ore` CLI option
  - New `GemManager::OreAdapter` class implementing ore-light integration
  - New `GemManager::BundlerAdapter` class (extracted from existing bundler logic)
  - New `GemManager::Factory` class for creating gem manager adapters
  - New `GemManager::Base` abstract base class defining the gem manager interface
  - New `OreNotAvailableError` and `UnknownGemManagerError` error classes
  - Acceptance tests for ore install and update commands (tagged with `:ore` metadata for conditional execution)
  - Unit tests for all gem manager adapter classes
  - README documentation for ore usage, including installation, CLI options, and example workflows
- New `-g` / `--gem-manager` CLI option to select gem manager (bundler or ore) for install/update commands
- New `Appraisal::Customize.reset!` class method to reset customization state (useful for testing)
- Improved test coverage from 66.7% to 76.4% line coverage, 61.5% to 77.4% branch coverage
  - New unit tests for `BundlerDSL` class (including APPRAISAL_INDENTER variations)
  - New unit tests for `Command` class
  - New unit tests for `Conditional` class
  - New unit tests for `Source` class
  - New unit tests for `Git` class
  - New unit tests for `Path` class
  - New unit tests for `OrderedHash` class
  - New unit tests for `Dependency` class
  - New unit tests for `Group` class
  - New unit tests for `Platform` class
  - New unit tests for `GemManager::Factory` class
  - New unit tests for error classes (`AppraisalsNotFound`, `OreNotAvailableError`, `UnknownGemManagerError`)
  - Enhanced `DependencyList` tests with edge cases
  - Enhanced `Gemfile` tests with load/run/dup edge cases
- Added documentation on hostile takeover of RubyGems
  - https://dev.to/galtzo/hostile-takeover-of-rubygems-my-thoughts-5hlo
- CLI configs for RuboCop, RubyGems, YARD, and JRuby (for local development only)

### Changed

- Improved test isolation for acceptance tests to prevent modification of parent project's Gemfile.lock
  - Added `BUNDLE_APP_CONFIG` isolation to prevent reading/writing parent's `.bundle/config`
  - Added explicit `BUNDLE_GEMFILE` prefix to all bundle commands in tests
  - Added `BUNDLE_LOCKFILE` environment variable to explicitly control where lockfiles are written
  - Set `BUNDLE_IGNORE_FUNDING_REQUESTS` and `BUNDLE_DISABLE_SHARED_GEMS` for cleaner test output
  - Added `BUNDLE_USER_CACHE` isolation to prevent polluting user's gem cache
  - Fixed overly broad `File` stubs in unit tests that interfered with RSpec error formatting
  - Changed `bundle_without_spec.rb` to use `skip_for` instead of `pending_for` to prevent test setup from running on unsupported Ruby versions (which was polluting the project Gemfile.lock with test gems)
- YARD CLI config switch from custom Kramdown support to yard-fence

### Fixed

- Fixed `BundlerAdapter#install` not passing `gemfile_path` to `Command.new`, which caused bundler to potentially write to the wrong Gemfile.lock when `Bundler.with_original_env` reset the environment
- Fixed ore-light adapter path resolution: ore now runs from the gemfile's directory so relative path dependencies resolve correctly (ore resolves paths relative to working directory, not gemfile location)
- Fixed Thor `invoke(:generate, [])` call in `update` command to pass empty options hash, preventing argument leakage

### Security

- Ore adapter now uses array-based command construction for `Kernel.system` calls instead of string interpolation, preventing potential shell injection vulnerabilities

## [3.0.0] - 2025-07-28

- Initial release as a hard fork of [appraisal v3.0.0.rc1](https://github.com/thoughtbot/appraisal/commit/602cdd9b5f8cb8f36992733422f69312b172f427) with many improvements - by @pboling
  - support for `eval_gemfile`
  - support for Ruby 1.8, 1.9, 2.0, 2.1, 2.2, 2.3, 2.4, 2.5, 2.6 (all removed, or planned-to-be, in thoughtbot's `appraisal`)
    - NOTE: The [setup-ruby GH Action](https://github.com/ruby/setup-ruby) only ships support for Ruby 2.3+, so older Rubies are no longer tested in CI. Compatibility is assumed thanks to [![Enforced Code Style Linter](https://img.shields.io/badge/code_style_&_linting-rubocop--lts-34495e.svg?plastic&logo=ruby&logoColor=white)](https://github.com/rubocop-lts/rubocop-lts) enforcing the syntax for the oldest supported Ruby, which is Ruby v1.8. File a bug if you find something broken.
  - Support for JRuby 9.4+
  - updated and improved documentation
  - maintainability tracked with QLTY.sh and the reek gem
  - code coverage tracked with Coveralls, QLTY.sh, and the kettle-soup-cover gem
  - other minor fixes and improvements

[Unreleased]: https://github.com/appraisal-rb/appraisal2/compare/v3.2.9...HEAD
[3.2.9]: https://github.com/appraisal-rb/appraisal2/compare/v3.2.8...v3.2.9
[3.2.9t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.2.9
[3.2.8]: https://github.com/appraisal-rb/appraisal2/compare/v3.2.7...v3.2.8
[3.2.8t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.2.8
[3.2.7]: https://github.com/appraisal-rb/appraisal2/compare/v3.2.6...v3.2.7
[3.2.7t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.2.7
[3.2.6]: https://github.com/appraisal-rb/appraisal2/compare/v3.2.5...v3.2.6
[3.2.6t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.2.6
[3.2.5]: https://github.com/appraisal-rb/appraisal2/compare/v3.2.4...v3.2.5
[3.2.5t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.2.5
[3.2.4]: https://github.com/appraisal-rb/appraisal2/compare/v3.2.3...v3.2.4
[3.2.4t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.2.4
[3.2.3]: https://github.com/appraisal-rb/appraisal2/compare/v3.2.2...v3.2.3
[3.2.3t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.2.3
[3.2.2]: https://github.com/appraisal-rb/appraisal2/compare/v3.2.1...v3.2.2
[3.2.2t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.2.2
[3.2.1]: https://github.com/appraisal-rb/appraisal2/compare/v3.2.0...v3.2.1
[3.2.1t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.2.1
[3.2.0]: https://github.com/appraisal-rb/appraisal2/compare/v3.1.4...v3.2.0
[3.2.0t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.2.0
[3.1.4]: https://github.com/appraisal-rb/appraisal2/compare/v3.1.3...v3.1.4
[3.1.4t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.1.4
[3.1.3]: https://github.com/appraisal-rb/appraisal2/compare/v3.1.2...v3.1.3
[3.1.3t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.1.3
[3.1.2]: https://github.com/appraisal-rb/appraisal2/compare/v3.1.1...v3.1.2
[3.1.2t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.1.2
[3.1.1]: https://github.com/appraisal-rb/appraisal2/compare/v3.1.0...v3.1.1
[3.1.1t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.1.1
[3.1.0]: https://github.com/appraisal-rb/appraisal2/compare/v3.0.9...v3.1.0
[3.1.0t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.1.0
[3.0.9]: https://github.com/appraisal-rb/appraisal2/compare/v3.0.8...v3.0.9
[3.0.9t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.0.9
[3.0.8]: https://github.com/appraisal-rb/appraisal2/compare/v3.0.7...v3.0.8
[3.0.8t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.0.8
[3.0.7]: https://github.com/appraisal-rb/appraisal2/compare/v3.0.6...v3.0.7
[3.0.7t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.0.7
[3.0.6]: https://github.com/appraisal-rb/appraisal2/compare/v3.0.5...v3.0.6
[3.0.6t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.0.6
[3.0.5]: https://github.com/appraisal-rb/appraisal2/compare/v3.0.4...v3.0.5
[3.0.5t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.0.5
[3.0.4]: https://github.com/appraisal-rb/appraisal2/compare/v3.0.3...v3.0.4
[3.0.4t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.0.4
[3.0.3]: https://github.com/appraisal-rb/appraisal2/compare/v3.0.2...v3.0.3
[3.0.3t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.0.3
[3.0.2]: https://github.com/appraisal-rb/appraisal2/compare/v3.0.1...v3.0.2
[3.0.2t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.0.2
[3.0.1]: https://github.com/appraisal-rb/appraisal2/compare/v3.0.0...v3.0.1
[3.0.1t]: https://github.com/appraisal-rb/appraisal2/releases/tag/v3.0.1
[3.0.0]:  https://github.com/appraisal-rb/appraisal2/compare/602cdd9b5f8cb8f36992733422f69312b172f427...v3.0.0
