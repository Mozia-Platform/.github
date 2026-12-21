<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/mozia-wordmark-panel.png">
    <img src="assets/mozia-wordmark.png" alt="Mozia" width="380">
  </picture>
</p>

<p align="center">
  <strong>Your Backend. Your Database. Your Hosting.</strong>
</p>

<p align="center">
  <a href="https://mozia.zossia.com/">Website</a> ·
  <a href="https://mozia.zossia.com/docs/">Documentation</a> ·
  <a href="https://mozia.zossia.com/docs/guide/quick-start">Quick Start</a>
</p>

<p align="center">
  <a href="https://github.com/Mozia-Platform/mozia-core/blob/main/LICENSE"><img alt="License: Apache-2.0" src="https://img.shields.io/badge/license-Apache--2.0-0157FB.svg"></a>
</p>

Mozia is an open-source backend for web and mobile apps: collections and records, app-user
authentication, access control, files and realtime, behind one REST API.

**You run it.** Mozia Core is self-hosted. It connects to a PostgreSQL database you control
and runs on infrastructure you choose, so the backend, the data and the hosting stay yours.

## Products

**Mozia Core 1.7.1** is the current release (tag `v1.7.1`). It ships with a refreshed SDK
set, published on its registries: `@mozia/js` 0.9.0, `@mozia/react-native` 0.4.0,
`mozia_flutter` 1.2.1, the iOS and Android SDKs 1.2.0, and the CLI 0.7.0. Each
component keeps its own version; see
[Platform releases](https://mozia.zossia.com/docs/guide/compatibility#mozia-platform-releases).
The source is public on GitHub.

| | What it is | Get it |
|---|---|---|
| **[Mozia Core](https://github.com/Mozia-Platform/mozia-core)** | The self-hosted backend: REST API, Dashboard, realtime | 1.7.1 · free, Apache-2.0 |
| **[JavaScript SDK](https://github.com/Mozia-Platform/mozia-js)** | Client for browsers, Node.js and React Native | `npm install @mozia/js` (0.9.0) · on npm |
| **[React Native SDK](https://github.com/Mozia-Platform/mozia-react-native)** | Provider and hooks on top of the JavaScript SDK | `npm install @mozia/react-native` (0.4.0) · on npm |
| **[Mozia CLI](https://github.com/Mozia-Platform/mozia-cli)** | Apps, keys and collections from the terminal | `npm install -g mozia-cli` (0.7.0) · on npm |
| **[Flutter SDK](https://github.com/Mozia-Platform/mozia-flutter)** | Pure-Dart client for Flutter and Dart apps | `flutter pub add mozia_flutter` (1.2.1) · on pub.dev |
| **[iOS SDK](https://github.com/Mozia-Platform/mozia-ios)** | Swift package for iOS and macOS | Swift Package Manager, `from: "1.2.0"` |
| **[Android SDK](https://github.com/Mozia-Platform/mozia-android)** | Kotlin client for Android | `io.github.mozia-platform:mozia-android:1.2.0` · on Maven Central |
| **[Documentation](https://mozia.zossia.com/docs/)** | Guides, API, SDK and CLI reference | [mozia.zossia.com/docs](https://mozia.zossia.com/docs/) · source in [mozia-docs](https://github.com/Mozia-Platform/mozia-docs) |
| **Mozia Cloud** | Mozia, hosted for you | Coming soon |

Any HTTP client can use the REST API too.

## What Mozia Core includes

- **Collections and records** with JSON storage, schema validation and a Parse-style query engine
- **App users** with sign-up, login, sessions and "sign out everywhere"
- **Access control**: collection permissions and record ACLs, closed by default
- **API keys**: public client keys and server keys, stored as hashes and shown once
- **Files** on local disk or S3-compatible storage
- **Dashboard**, opt-in DevTools, and backup and restore for your own server
- **BETA features**: Realtime live queries over Laravel Reverb (1.0.0), Push notifications
  (1.3.0), Webhooks (1.4.0), Lifecycle Hooks (1.5.0), an OSS Functions Runtime (1.6.0), and
  Advanced Record Authorization with per-collection `access_policy` (1.7.0, Dashboard editor
  since 1.7.1)

Push notifications, Webhooks, Lifecycle Hooks, an OSS Functions Runtime, and Advanced Record
Authorization are all available in **BETA**. The legacy in-process Cloud Code remains disabled;
payments and Mozia Cloud are not part of self-hosted Core. Core runs on PHP 8.2 and 8.4 with
**PostgreSQL 16**, **MySQL 8.4**, or **MariaDB 10.11/11.4**; SQLite is not supported in
production.

## Get started

Follow the [Quick Start](https://mozia.zossia.com/docs/guide/quick-start)
to run Core with Docker, create an app and make your first request. Then, from JavaScript:

```ts
import { Mozia } from '@mozia/js';

const mozia = new Mozia({
  serverURL: 'https://your-mozia-server.example',
  appKey: 'your-public-client-key', // never ship a server key in an app
});

// Returns what the collection's permissions allow this caller to read.
const { data: records } = await mozia.records.query(appId, collectionId, { limit: 10 });
```

## Documentation

The [documentation](https://mozia.zossia.com/docs/) covers concepts, the API reference, SDK and
CLI guides, deployment, operations and
[supported features](https://mozia.zossia.com/docs/guide/features). Its source is in
[`mozia-docs`](https://github.com/Mozia-Platform/mozia-docs).

## Community

- [Getting help](https://github.com/Mozia-Platform/.github/blob/main/SUPPORT.md): documentation, issues and what support is available
- [Contributing](https://github.com/Mozia-Platform/mozia-core/blob/main/CONTRIBUTING.md)
- [Security policy](https://github.com/Mozia-Platform/mozia-core/blob/main/SECURITY.md): report vulnerabilities privately, not in issues
- [Code of Conduct](https://github.com/Mozia-Platform/.github/blob/main/CODE_OF_CONDUCT.md)
- [Roadmap](https://mozia.zossia.com/roadmap/) · [Community](https://mozia.zossia.com/community/) · [Sponsor Mozia](https://mozia.zossia.com/sponsor/)
- [Report a bug](https://github.com/Mozia-Platform/mozia-core/issues/new?template=bug_report.yml) ·
  [Request a feature](https://github.com/Mozia-Platform/mozia-core/issues/new?template=feature_request.yml)

## License

Mozia is licensed under the [Apache License 2.0](https://github.com/Mozia-Platform/mozia-core/blob/main/LICENSE).
Created and maintained by Mokhlas Hussein ([@iMokhles](https://github.com/iMokhles)) ·
[contact@imokhles.com](mailto:contact@imokhles.com)
