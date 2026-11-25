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
  Build freely. Deploy on your terms.
</p>

<p align="center">
  <a href="https://www.apache.org/licenses/LICENSE-2.0"><img alt="Mozia Core is licensed Apache-2.0" src="https://img.shields.io/badge/Mozia%20Core-Apache%202.0-0157FB.svg"></a>
</p>

---

## What is Mozia?

Mozia is an open-source backend platform for building modern applications with typed
collections, app-user auth, access control, file storage, and LiveQuery-style
subscriptions (Beta).

**You run it.** Mozia Core is self-hosted: it connects to a PostgreSQL database you
control and runs on infrastructure you choose. There is no hosted Mozia service, and none
is assumed. That is the point of the tagline — the backend, the database and
the hosting are all yours.

> **Release status.** Mozia Core **1.0.0** is tagged, and `@mozia/js` **0.3.0** and
> `@mozia/react-native` **0.2.0** are on npm. The repositories below are private while the
> public release is prepared, so their links will not resolve for everyone. The REST API is
> usable with any HTTP client; the CLI 0.2.0, Flutter, iOS and Android SDKs are not
> published yet. Documentation will be published alongside the public release.

Mozia Core 1.0.0 runs on **PHP 8.2 or newer** and **PostgreSQL 16**, the engine it was
qualified on. MySQL, MariaDB and SQLite are not supported in production.

**Comparable to:** Firebase, Supabase, Parse Server, Appwrite

**Differentiator:** an opt-in DevTools suite for debugging, query analysis, and realtime transparency.

---

## Key Features (Core 1.0)

| Feature | Description |
|---------|-------------|
| **Dynamic Collections** | JSONB storage, schema validation, indexed fields |
| **Parse-style Query Engine** | `$eq`, `$gt`, `$in`, `$regex`, `$exists` and more; offset and cursor pagination |
| **Auth and keys** | App-user signup, login and sessions; public keys for clients, secret keys server-side only |
| **ACL** | Collection grants, record ACLs and field hiding, closed by default |
| **File Storage** | Local disk or S3-compatible, 50 MiB per file |
| **Realtime (Beta)** | LiveQuery-style subscriptions over Laravel Reverb (Pusher protocol); best effort, at most once |

**Not in Core 1.0:**

| Feature | What happens |
|---------|--------------|
| Push notifications | `push/send` answers `501 PUSH_UNAVAILABLE` |
| Cloud functions and hooks | answer `503 CLOUD_CODE_DISABLED` |
| Payments | not supported in 1.0 |
| Hosted service, billing, quotas | not part of Core |

Push and functions need a server key, which a client must never hold, so the client SDKs
(JavaScript, React Native, Flutter, iOS, Android) refuse them locally with
`CLIENT_UNSUPPORTED` and send no request. The CLI, a developer tool, reports Core's 501 and
503.

---

## DevTools

Mozia includes **8 developer tools** for debugging and observability. They are **opt-in**:
a deployment enables them with `MOZIA_DEVTOOLS_ENABLED`.

| Tool | Purpose |
|------|---------|
| Query Playground | Run queries interactively |
| Query Analyzer | View SQL execution plan |
| API Debugger | Inspect and replay API requests |
| Realtime Tester | Test subscriptions manually |
| Event Inspector | Watch platform events |
| Time Travel | View record version history |
| Subscription Visualizer | See which subscriptions match records |
| Event Logs | Inspect system events |

---

## Ecosystem

| Repository | Package | Description | Release state |
|------------|---------|-------------|---------------|
| [mozia-core](https://github.com/Mozia-Platform/mozia-core) | — | Core backend platform (Laravel) | 1.0.0 tagged (`v1.0.0`); not yet public |
| [mozia-js](https://github.com/Mozia-Platform/mozia-js) | `@mozia/js` | JavaScript/TypeScript SDK | 0.3.0 on npm |
| [mozia-react-native](https://github.com/Mozia-Platform/mozia-react-native) | `@mozia/react-native` | React Native SDK | 0.2.0 on npm |
| [mozia-flutter](https://github.com/Mozia-Platform/mozia-flutter) | `mozia_flutter` | Flutter / Dart SDK | 0.2.0 candidate; not on pub.dev |
| [mozia-ios](https://github.com/Mozia-Platform/mozia-ios) | `Mozia` (SwiftPM) | Swift SDK for iOS/macOS | 0.2.0 candidate; no release tag |
| [mozia-android](https://github.com/Mozia-Platform/mozia-android) | `mozia-android` | Kotlin SDK for Android | 0.2.0 candidate; not on Maven Central, coordinates provisional |
| [mozia-cli](https://github.com/Mozia-Platform/mozia-cli) | `mozia-cli` | Command-line interface | 0.2.0 candidate; npm has 0.1.0 |
| [mozia-docs](https://github.com/Mozia-Platform/mozia-docs) | — | Older standalone docs site; Core's `docs-site` is canonical | — |

No SDK is part of the Core 1.0 support contract; the REST API is the supported interface.
Every SDK speaks Core's realtime flow over Reverb. The iOS and Android socket clients are
implemented in the 0.2.0 candidates and not yet released.

---

## Documentation

📚 **[Documentation](https://github.com/Mozia-Platform/mozia-core/tree/main/docs-site)**, shipped in
the Core repository and canonical for Core 1.0:

- Quick start, concepts, data, files, authentication, realtime
- [Supported features](https://github.com/Mozia-Platform/mozia-core/blob/main/docs-site/guide/features.md) and known limitations
- API reference
- SDK status pages (JavaScript, React Native, Flutter, iOS, Android, CLI)
- Deployment, operations, backup and restore

---

## Architecture

```
Client Apps (Web, Mobile, CLI)
         ↓
Mozia SDK
         ↓
Mozia API
         ↓
Auth / ACL
         ↓
Query Engine
         ↓
PostgreSQL
         ↓
Realtime queue worker
         ↓
Reverb (Pusher protocol, Beta)
         ↓
WebSocket Clients
```

**Stack:** Laravel (PHP 8.2+), React, PostgreSQL 16, Queue Workers; Redis optional

---

## Getting Started

The REST API works today with any HTTP client. For JavaScript:

```bash
npm install @mozia/js
```

> This installs **0.3.0**, the version the example below uses. For React Native,
> `npm install @mozia/react-native` installs **0.2.0**. The CLI is on npm only at the
> older 0.1.0, and the Flutter, Swift and Kotlin SDKs are **not published yet**.

```ts
import { Mozia } from '@mozia/js';

const mozia = new Mozia({
  serverURL: 'https://your-mozia-server.example',
  appKey: 'your-public-app-key', // a public key; never ship a secret key
  // Realtime (Beta): your Reverb settings, passed explicitly
  reverbKey: 'your-reverb-app-key',
  reverbHost: 'your-mozia-server.example',
  reverbPort: 443,
  reverbSecure: true,
});

// Auth
const { data } = await mozia.auth.login(appId, {
  email: 'user@example.com',
  password: 'secret',
});
const client = mozia.withSession(data.session_token);

// Records: collections are addressed by numeric id
const collectionId = 1;
const { data: records } = await client.records.query(appId, collectionId, {
  where: { status: 'active' },
  limit: 10,
});
await client.records.create(appId, collectionId, { title: 'Hello Mozia' });

// Realtime (Beta): subscribes by collection name; delivery is best effort
const unsubscribe = await client.livequery.subscribe(
  appId,
  'posts',
  { where: { status: 'published' } },
  { onEnter: (r) => console.log('created', r),
    onUpdate: (r) => console.log('updated', r),
    onLeave: (r) => console.log('deleted', r),
    onError: (e) => console.warn(e.code) }
);
```

---

## Contributing

We welcome contributions! Whether you're fixing bugs, adding features, or improving documentation — every contribution helps.

- [Code of Conduct](https://github.com/Mozia-Platform/.github/blob/main/CODE_OF_CONDUCT.md)
- [Report a bug](https://github.com/Mozia-Platform/mozia-core/issues/new?template=bug_report.md)
- [Request a feature](https://github.com/Mozia-Platform/mozia-core/issues/new?template=feature_request.md)

---

## License

Mozia is licensed under the **Apache License 2.0**. See [LICENSE](https://www.apache.org/licenses/LICENSE-2.0) for details.
Copyright © 2026 Mokhlas Hussein.
