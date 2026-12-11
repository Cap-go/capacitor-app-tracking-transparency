# capacitor-app-tracking-transparency

Show Apple's App Tracking Transparency prompt and read the user's choice from your Capacitor app. Required before you access the IDFA for ads or attribution on iOS.

<a href="https://capgo.app/?ref=plugin_att"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-app-tracking-transparency" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_att">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_att) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-app-tracking-transparency` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-app-tracking-transparency to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_att) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_att)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-app-tracking-transparency/main/assets/github-social-preview.png" alt="@capgo/capacitor-app-tracking-transparency for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Request permission**: `requestPermission()` shows the iOS tracking prompt and returns the result.
- **Read status**: `getStatus()` returns the current authorization without prompting.
- **Native framework**: uses Apple's `AppTrackingTransparency` framework.
- **Simple states**: authorized, denied, restricted or not determined.
- **Platforms**: iOS, Android and Web. The prompt is iOS only. On Android and web, `requestPermission()` and `getStatus()` return `authorized` without prompting.

## Why Capacitor App Tracking Transparency?

A simple, **free**, and **lightweight** plugin for iOS App Tracking Transparency:

- **iOS 14+ compliance** - Handle Apple's App Tracking Transparency requirements
- **Permission status** - Check current authorization status without prompting
- **Request permission** - Display the native iOS permission dialog
- **Cross-platform** - Returns `authorized` on Android/Web for transparent usage
- **Modern package management** - Supports both Swift Package Manager (SPM) and CocoaPods (SPM-ready for Capacitor 9)
- **Zero dependencies** - Minimal footprint, no bloat

Perfect for apps using IDFA, advertising SDKs, analytics tracking, or any feature that tracks users across apps and websites.

## Documentation

The most complete doc is available here: https://capgo.app/docs/plugins/app-tracking-transparency/

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-app-tracking-transparency` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-app-tracking-transparency@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-app-tracking-transparency` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-app-tracking-transparency
npx cap sync
```

## iOS

Add the `NSUserTrackingUsageDescription` key to your `Info.plist` file:

```xml
<key>NSUserTrackingUsageDescription</key>
<string>This identifier will be used to deliver personalized ads to you.</string>
```

The string should explain why you need tracking permission. This message will be displayed to users when requesting permission.

### Localizing the Permission Message

To provide localized versions of the tracking permission message, create `InfoPlist.strings` files for each language:

1. Create a `InfoPlist.strings` file in your Xcode project
2. Add the `NSUserTrackingUsageDescription` key with a localized value:

```
"NSUserTrackingUsageDescription" = "This identifier will be used to deliver personalized ads to you.";
```

## Android

App Tracking Transparency is an iOS-only framework. This plugin returns `authorized` status on Android to allow transparent cross-platform usage without conditional code.

## Web

Returns `authorized` status on Web for development purposes and transparent cross-platform usage.

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Need more features? Full-suite Capgo plugins

This plugin is a focused, lightweight package. If you need a broader native feature set in one plugin:

- [`@capgo/capacitor-permissions`](https://github.com/Cap-go/capacitor-permissions) ([docs](https://capgo.app/docs/plugins/permissions/)) — Need more than Checking and requesting iOS App Tracking Transparency (ATT) authorization (`appTrackingTransparency` in `permissions` vs `getStatus`/`requestPermission` in `app-tracking-transparency`)? `@capgo/capacitor-permissions` includes this plus Unified checking/requesting for 20+ iOS & Android permissions, batch `checkMultiple`/`requestMultiple`, `shouldShowRationale`, `requestPreciseLocation`, and `openSettings`.

### Complementary Capgo plugins

- [`@capgo/capacitor-admob`](https://github.com/Cap-go/capacitor-admob) ([docs](https://capgo.app/docs/plugins/admob/)) — `capacitor-admob` bundles iOS ATT helpers (`trackingAuthorizationStatus`/`requestTrackingAuthorization`) alongside full AdMob ads; use `capacitor-app-tracking-transparency` for standalone ATT without AdMob.
- [`@capgo/capacitor-facebook-analytics`](https://github.com/Cap-go/capacitor-facebook-analytics) ([docs](https://capgo.app/docs/plugins/facebook-analytics/)) — Request iOS ATT consent with `capacitor-app-tracking-transparency`, then pass the result to `capacitor-facebook-analytics` (`enableAdvertiserTracking`).

<!-- capgo-related-plugins:end -->

## API

<docgen-index>

* [`getStatus()`](#getstatus)
* [`requestPermission()`](#requestpermission)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor App Tracking Transparency Plugin.

A plugin to request and check user authorization for app tracking
on iOS devices. Uses Apple's App Tracking Transparency framework.

### getStatus()

```typescript
getStatus() => Promise<AppTrackingStatusResponse>
```

Gets the current tracking authorization status without prompting the user.

**Returns:** <code>Promise&lt;<a href="#apptrackingstatusresponse">AppTrackingStatusResponse</a>&gt;</code>

**Since:** 1.0.0

--------------------


### requestPermission()

```typescript
requestPermission() => Promise<AppTrackingStatusResponse>
```

Requests user authorization to access app-related data for tracking.
Displays the native iOS tracking permission dialog.

Note: This method will only show the dialog once. Subsequent calls
will return the stored authorization status without showing the dialog.

**Returns:** <code>Promise&lt;<a href="#apptrackingstatusresponse">AppTrackingStatusResponse</a>&gt;</code>

**Since:** 1.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 1.0.0

--------------------


### Interfaces


#### AppTrackingStatusResponse

Response object containing the tracking authorization status.

| Prop         | Type                                                            | Description                                | Since |
| ------------ | --------------------------------------------------------------- | ------------------------------------------ | ----- |
| **`status`** | <code><a href="#apptrackingstatus">AppTrackingStatus</a></code> | The current tracking authorization status. | 1.0.0 |


### Type Aliases


#### AppTrackingStatus

Possible values for the tracking authorization status.

- `authorized`: User has authorized access to app-related data for tracking
- `denied`: User has denied access to app-related data for tracking
- `notDetermined`: User has not yet received the authorization request
- `restricted`: Authorization is restricted (e.g., parental controls, MDM)

<code>'authorized' | 'denied' | 'notDetermined' | 'restricted'</code>

</docgen-api>
