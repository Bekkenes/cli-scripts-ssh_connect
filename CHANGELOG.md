# Changelog

## 2026-11-23

### Fixed
- Only the first alias on a `Host` line was shown; all aliases are listed now.
- Indented `Host` lines and files pulled in with `Include` were ignored.
- A missing `~/.ssh/config` gave a grep error instead of a clear message.
- README: closed an unterminated code block.

### Changed
- `SSH_CONFIG` can point to another config file; `ssh` replaces the script process (`exec`).
