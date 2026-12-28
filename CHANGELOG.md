# Changelog

## [4.1.0](https://github.com/tmux-revamped/tmux-disk-revamped/compare/v4.0.2...v4.1.0) (2026-12-28)

### Bug Fixes

* **ci:** keep node_modules out of coverage gate ([9809654](https://github.com/tmux-revamped/tmux-disk-revamped/commit/9809654549a3eb009743b4837834147539e29c08))
* offer no file after a fish option's value ([407e956](https://github.com/tmux-revamped/tmux-disk-revamped/commit/407e9569a59b297145d7053a6019b5961f22a55b))

### Features

* draw shorter disk forms on narrow clients ([22af2f7](https://github.com/tmux-revamped/tmux-disk-revamped/commit/22af2f794f4801d990f47ab45d4694e0e7cb54cb))
* drop detail placeholders on narrow clients ([592d1fb](https://github.com/tmux-revamped/tmux-disk-revamped/commit/592d1fb979002b1fa5db3631aaa6869641d61ae5))
* read disk read and write rates on macOS ([3022c8f](https://github.com/tmux-revamped/tmux-disk-revamped/commit/3022c8fa92937e63d5b2909bdaa8e96d6915fda1))

## [4.0.2](https://github.com/tmux-revamped/tmux-disk-revamped/compare/v4.0.1...v4.0.2) (2026-11-30)

### Bug Fixes

* keep a multi-line status line whole ([143b9f4](https://github.com/tmux-revamped/tmux-disk-revamped/commit/143b9f4da96bdca44d4aa0cfb7375fb613a2a42d))

## [4.0.1](https://github.com/tmux-revamped/tmux-disk-revamped/compare/v4.0.0...v4.0.1) (2026-11-29)

### Bug Fixes

* meet the family's lint and test rules ([bb72013](https://github.com/tmux-revamped/tmux-disk-revamped/commit/bb7201353d37e47c6a196635db06174ccaaa2422))

## [4.0.0](https://github.com/tmux-revamped/tmux-disk-revamped/compare/v3.0.0...v4.0.0) (2026-11-20)

* feat!: rewrite the plugin in POSIX sh ([004d42d](https://github.com/tmux-revamped/tmux-disk-revamped/commit/004d42d2cadc4de7a849cfa1c3434c6856c011b7))

### BREAKING CHANGES

* the script moved from src/disk.sh to
bin/disk-revamped. A placeholder is printed by "disk-revamped status
NAME", where it was "disk.sh NAME", "disk.sh start" is now
"disk-revamped apply", and the popup view "eat_view" is now "scan".
bash is no longer required. A tmux option set to nothing now means
its default, where a separator or a label set to nothing used to
stay empty. The environment variable DISK_HISTORY_MAX is now
DISK_REVAMPED_HISTORY_LENGTH, and CACHE_*, PLUGIN_LOG_NS and
DISK_SELF are gone.

## [3.0.0](https://github.com/tmux-revamped/tmux-disk-revamped/compare/v2.0.3...v3.0.0) (2026-11-18)

### Documentation

* add the settings and value rules ([5de849e](https://github.com/tmux-revamped/tmux-disk-revamped/commit/5de849edc44a71f038824ff055ee26d5f1441261))

### BREAKING CHANGES

* decided on its own, apart from the alias rule, which
is about names.

## [2.0.3] - 2026-11-17

### Fixed

* `prefix + M-d` opened a card with empty values when nothing had filled the
  cache yet, as on a status line without a disk placeholder. The card now reads
  the disk first in that case.
* The card of `prefix + M-d` scrolled its own head out of the popup on a
  machine with many volumes. It now lists as many mounts as the popup has rows
  for, cuts each at the popup's width and counts the rest.

## [2.0.2] - 2026-11-16

### Fixed

* A popup opened from a checkout path holding a `#` ran the wrong path,
  because the popup command doubled the `#` and tmux 3.6 and later expand no
  format there. The command now writes each `#` through `printf '%b'`, so
  it reads the same on every tmux version.

## [2.0.1] - 2026-11-15

### Fixed

* A desktop notification whose title or message held a double quote or a
  backslash broke the AppleScript that showed it, and text after the quote ran
  as AppleScript. Notifications now go through the family's shared notifier,
  which hands the title and message to `osascript` and `notify-send` as
  arguments.
* The plugin path is quoted with `printf %q`, with every `#` doubled, in each
  `#()` status call and in the key binding's `run-shell` command, so a plugin
  directory whose path holds a space, a quote or a `#` no longer breaks every
  metric and the binding. Placeholders are spliced by prefix and suffix instead
  of a pattern substitution, which treats a backslash differently in bash 3.2
  and bash 5.
* The usage card and space-scan popups quote the plugin path, so they open when
  the plugin is installed under a directory whose name contains a space or a
  single quote.
* Switching from options mode back to jobs mode left the background process
  running. Jobs mode now releases it, and it exits on its next tick.

## [2.0.0] - 2026-10-17

### Changed

* **Breaking:** the detail popup is now bound to `prefix + M-d` by default, the
  key the family allocation gives this plugin, where it used to stay unbound
  until `@disk_revamped_popup_key` was set. Set the option to `off` to keep it
  unbound. The what-is-eating-space popup stays opt-in behind
  `@disk_revamped_eat_key`.
* The options-mode background process reads every option it needs in one tmux
  call per tick, sends its cache writes and published values in a second, and
  keeps its functions out of the environment of the commands it runs. The all-
  disks listing refreshes every `@disk_revamped_detail_interval` seconds, 60
  by default, and options mode ticks every `@disk_revamped_interval` seconds,
  30 by default.

### Fixed

* A mount path holding `#`, from the all-disks listing or
  `@disk_revamped_mounts`, reached the status line as a tmux format, so
  `#(...)` in a path ran a command and `#[...]` restyled the bar. Every `#` in
  a mount path is now doubled before tmux sees it.
* The what-is-eating-space scan descended into other filesystems mounted below
  the scan path and ignored dot entries, so a network mount could stall it and
  `~/.cache` never showed. It now stays on one filesystem and includes dot
  entries.
* Every refresh ran `df -i`, `diskutil info`, a kilobyte `df` and one `df` per
  pinned mount even when the status line showed none of the inode, purgeable,
  fill or mounts values. Each of those probes now runs only when a metric that
  needs it is on the status line.
* The fill rate compared used space in whole gigabytes across one tick, so a
  disk either showed nothing or jumped to about `+120G/h` the moment the
  rounded figure moved by one. Used and available space for the fill rate and
  time-until-full are now read in kilobytes.
* On Linux the read and write rates summed every line of `/proc/diskstats`, so
  a write was counted once for the disk, again for its partition, and again
  for any device-mapper, loop or zram device above it. Only whole block
  devices listed in `/sys/block`, other than loop, ram, dm and zram devices,
  are counted now.
* In options mode, running the entry point a second time, as two overlapping
  config reloads do, found no placeholders left in the status line and
  published nothing, which froze every value. A metric whose option read is
  already on the status line now counts as used.
* A comma-decimal locale such as pt_BR printed rates as `2,0MB/s`. The
  formatters now run under the C locale.
* On macOS every value rendered empty when GNU coreutils came first on PATH,
  because the BSD-only `df -g` reached GNU `df`, which rejects it. The macOS
  readers now call `/bin/df`.

### Added

* `@disk_revamped_render 'options'` replaces the `#()` calls with tmux option
  reads, written by one background process per server every
  `@disk_revamped_interval` seconds, 30 by default. tmux reruns a `#()` call on every redraw, so a
  shared bar ran each one about once a second and painted values one by one.
* `@disk_revamped_fixed_width 'on'` pads each value to its widest form, and
  `@disk_revamped_<metric>_width` sets one metric's width, so a value changing
  length no longer shifts the rest of the status line.
* Metric labels. `@disk_revamped_<metric>_label` prints an icon or word before a value
  only when the value is not empty, and `@disk_revamped_icons` set to `nerd` labels
  every metric from a Nerd Font set. The default adds no labels.

## [1.2.0] - 2026-06-29

### Added

* Free-space placeholder `#{disk_free}` reporting available space, the figure
  most people look for.
* Auto-scaling size units: `#{disk_used}`, `#{disk_total}`, and `#{disk_free}`
  switch from gigabytes to terabytes once a value reaches 1024G.
* Inode usage placeholder `#{disk_inodes}` from `df -i`, so a disk that is "free
  but cannot write" is visible.
* Fill-rate and time-until-full placeholders `#{disk_fill_rate}` and
  `#{disk_full_eta}`, computed from the change in used space with the previous
  reading kept in a tmux option.
* Usage sparkline `#{disk_graph}` backed by a bounded ring buffer in a tmux
  option, never a temp file.
* Pinned-mount placeholder `#{disk_mounts}` listing usage for the mounts named in
  `@disk_revamped_mounts`.
* APFS purgeable-space placeholder `#{disk_purgeable}` on macOS via `diskutil`,
  empty on other platforms.
* Full-disk desktop notification, off by default, enabled with
  `@disk_revamped_notify`, fired once per threshold crossing through a single
  notifier seam.
* Detail popup and a what-is-eating-space popup. The space scan runs `du` in a
  detached worker and caches the result; both popups are gated on tmux 3.2 and
  bound only when `@disk_revamped_popup_key` or `@disk_revamped_eat_key` is set.
* A `doctor` subcommand that reports the detected platform, usage source, and
  available tools, and explains why a value is empty on this host.

## [1.1.1] - 2026-06-23

### Changed

* Self-audit for the family hardening pass. Usage, per-disk listing, and the I/O
  read and write rates are covered on both macOS and Linux, and the default
  segment colors are named colors that survive the tmux 3.7 format-expansion
  change. No code change needed.

## [1.1.0] - 2026-06-20

### Added

* Disk read and write I/O rate placeholders `#{disk_read}` and `#{disk_write}`
  from /proc/diskstats deltas on Linux, with previous counters kept in tmux
  options so no temp file is needed.
* Multi-disk placeholder `#{disk_all}` listing every mounted real disk, joined by
  a configurable separator.

## [1.0.0] - 2026-06-19

### Added

* Disk usage placeholders: `#{disk_percentage}`, `#{disk_icon}`,
  `#{disk_fg_color}`, `#{disk_bg_color}`, `#{disk_used}`, `#{disk_total}`.
* Non-blocking design: `df` runs in a background worker and the values are read
  from tmux user-options, with no temp files.
* Configurable mount point, thresholds, icons, colors, and formats.
* macOS via `df -g`, Linux via `df -BG`.
