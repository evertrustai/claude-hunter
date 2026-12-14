---
name: hunter-mobile
description: Start mobile app security testing
---

# /hunter-mobile

Start mobile application security testing for Android or iOS.

## Instructions

1. Ask the user for the app details:
   - Platform: Android, iOS, or both
   - APK/IPA available?
   - Testing environment: physical device, emulator, proxy setup
2. Load platform-specific skills:
   - **Android**: `mobile/android-apk-reverse-engineering`, `mobile/apk-redteam-pipeline`
   - **iOS**: `mobile/analyzing-ios-app-security-with-objection`
   - **General**: `mobile/conducting-mobile-app-penetration-test`
3. Walk through mobile testing checklist:
   - Static analysis: decompile, review code, find hardcoded secrets
   - Dynamic analysis: intercept traffic, test API calls
   - Authentication: token storage, session management
   - Data storage: shared preferences, SQLite, keychain
   - Network: certificate pinning bypass, proxy detection
   - Business logic: client-side validation bypass
4. API testing: load `api/` skills for the backend API
