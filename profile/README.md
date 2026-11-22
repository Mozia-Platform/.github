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

Mozia is an open-source backend platform for building modern applications with databases,
auth, file storage, cloud code, and LiveQuery-style subscriptions.

**You run it.** Mozia Core is self-hosted: it connects to a PostgreSQL database you
control and runs on infrastructure you choose. No hosted Mozia service is required to use
it, and none is assumed. That is the point of the tagline — the backend, the database and
the hosting are all yours.

> **Release status.** Mozia has not had a public release yet. The repositories below are
> private while that is prepared, so their links will not resolve for everyone. The REST
> API is usable today with any HTTP client; most SDKs are not installable from a registry
> yet. Documentation will be published alongside the first release.

Current status: alpha, self-hostable, and actively improving.

**Comparable to:** Firebase, Supabase, Parse Server, Appwrite

**Differentiator:** Built-in DevTools suite for debugging, query analysis, and realtime transparency.

---

## Key Features

| Feature | Description |
|---------|-------------|
| **Dynamic Collections** | JSONB storage, schema validation, indexed fields |
| **Parse-style Query Engine** | `$eq`, `$gt`, `$in`, `$regex`, `$exists` and more |
| **Realtime** | LiveQuery-style subscriptions with optional websocket delivery |
| **Cloud Functions** | Invoke server-side logic; beforeSave, afterSave, beforeDelete, afterDelete hooks |
| **Push Notifications** | FCM and APNS support |
| **File Storage** | ACL-aware upload, URL generation, deletion |
| **ACL** | Role-based access control per record |
| **Event Bus** | Internal event-driven architecture |

---

## DevTools

Mozia includes **8 developer tools** for debugging and observability:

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

| Repository | Description |
|------------|-------------|
| [mozia-core](https://github.com/Mozia-Platform/mozia-core) | Core backend platform (Laravel) |
| [mozia-js](https://github.com/Mozia-Platform/mozia-js) | JavaScript/TypeScript SDK |
| [@mozia/react-native](https://github.com/Mozia-Platform/mozia-react-native) | React Native SDK |
| [mozia-ios](https://github.com/Mozia-Platform/mozia-ios) | Swift SDK for iOS/macOS |
| [mozia-android](https://github.com/Mozia-Platform/mozia-android) | Kotlin SDK for Android |
| [mozia-cli](https://github.com/Mozia-Platform/mozia-cli) | Command-line interface |
| [mozia-docs](https://github.com/Mozia-Platform/mozia-docs) | Documentation site |

---

## Documentation

📚 **[Documentation](https://github.com/Mozia-Platform/mozia-docs)**

- Quick Start
- Concepts (Apps, Collections, Records, ACL, Realtime)
- SDK guides (JavaScript, iOS, Android)
- Examples (Blog, Chat, Ecommerce, Social)
- Platform API reference
- DevTools guides
- Deployment & self-hosting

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
Event Bus
         ↓
Realtime System
         ↓
WebSocket Clients
```

**Stack:** Laravel (PHP), React, PostgreSQL, Redis, Queue Workers

---

## Getting Started

The REST API works today with any HTTP client. For JavaScript:

```bash
npm install @mozia/js
```

> This installs **0.2.0**, the current npm latest. The SDK source has moved on to 0.3.0,
> which is not published yet, so the newest documented behaviour is not what you get from
> the registry. The other SDKs — React Native, Flutter, Swift and Kotlin — are **not
> published at all**.

```ts
import { Mozia } from '@mozia/js';

const mozia = new Mozia({
  serverURL: 'https://your-mozia-server.com',
  appKey: 'your-app-key',
});

// Auth
const { data } = await mozia.auth.login(appId, {
  email: 'user@example.com',
  password: 'secret',
});
const client = mozia.withSession(data.session_token);

// Records
const { data: records } = await client.records.query(appId, collectionId, {
  where: { status: 'active' },
  limit: 10,
});
await client.records.create(appId, collectionId, { title: 'Hello Mozia' });

// Realtime
const unsubscribe = await mozia.livequery.subscribe(
  appId,
  'posts',
  { where: { status: 'published' }, order: '-created_at' },
  { onEnter: (r) => console.log('created', r),
    onUpdate: (r) => console.log('updated', r),
    onLeave: (r) => console.log('deleted', r) }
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
