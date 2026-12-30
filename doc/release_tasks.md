# Tasks at release time

- Apply doc/appdocs_pending.md to the online documentation; move the applied lines to "Released".
- Crash reports: set the default repository for reported crashes (src/lib/esru_util.c,
  `crash_repo`, now danielcostola/ESP-rSource) to the repository the community will use.
- Update the version number (Version, src/lib/version.F) and debian/changelog.
- Check the CircleCI homologation and release (Debian and Ubuntu packages) jobs passed on the release pull request.
- Windows: test the installer on a Windows computer; if needed, a pull request from homologation into pre-release-win builds it on CircleCI.
