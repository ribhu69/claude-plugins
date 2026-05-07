---
name: release-prep
description: Complete iOS release preparation checklist — version bump, changelog, build verification, and App Store submission steps
---

# iOS Release Prep

When invoked, guide through the complete pre-release workflow.

## Step 1 — Confirm release version
- Ask: "What version are we releasing? (e.g. 2.4.0)"
- Check current version: look in `project.pbxproj` for `MARKETING_VERSION` or `Info.plist` for `CFBundleShortVersionString`
- Confirm build number needs incrementing too (`CURRENT_PROJECT_VERSION`)

## Step 2 — Version bump
Show what to change:
- `MARKETING_VERSION = <new version>` in `.pbxproj`
- `CURRENT_PROJECT_VERSION` — increment by 1
- If there's a `version.xcconfig` or similar, update there too

## Step 3 — Changelog
- Run the `changelog` skill to generate release notes
- Ensure `CHANGELOG.md` is updated with the new version entry
- Draft App Store release notes (plain language, max 4000 chars)

## Step 4 — Pre-release checklist

**Code**
- [ ] All features for this release merged to main/release branch
- [ ] No debug flags or temporary code left in
- [ ] All tests passing: `xcodebuild test`

**Build**
- [ ] Archive builds successfully: `xcodebuild archive`
- [ ] No new warnings introduced
- [ ] App runs on minimum supported iOS version (on device)
- [ ] App runs on latest iOS (on device)
- [ ] Memory leaks checked with Instruments

**App Store**
- [ ] Screenshots updated if UI changed
- [ ] App Store description updated if needed
- [ ] Privacy manifest (`PrivacyInfo.xcprivacy`) up to date
- [ ] Export compliance answered
- [ ] TestFlight build submitted and tested

## Step 5 — Create release tag
```bash
git tag -a v<version> -m "Release v<version>"
git push origin v<version>
```

## Step 6 — Post-release
- [ ] Monitor crash rates in first 24 hours
- [ ] Check App Store reviews
- [ ] Close the Jira release on the board
