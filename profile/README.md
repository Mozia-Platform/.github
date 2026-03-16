# Mozia Platform

**Open-source Backend Platform (MBaaS)** — Self-hosted Firebase alternative with realtime APIs, developer debugging tools, and built-in observability.

[![License](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)

---

## What is Mozia?

Mozia is a **fully functional** open-source backend platform that provides everything you need to build modern applications — databases, realtime subscriptions, cloud functions, push notifications, file storage, and role-based access control — all with a single self-hosted deployment.

**Comparable to:** Firebase, Supabase, Parse Server, Appwrite

**Differentiator:** Built-in DevTools suite for debugging, query analysis, and realtime transparency.

---

## Key Features

| Feature | Description |
|---------|-------------|
| **Dynamic Collections** | JSONB storage, schema validation, indexed fields |
| **Parse-style Query Engine** | `$eq`, `$gt`, `$in`, `$regex`, `$exists` and more |
| **Realtime** | LiveQuery subscriptions via WebSocket (Reverb/Pusher) |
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
| [mozia](https://github.com/Mozia-Platform/mozia) | Core backend platform (Laravel) |
| [mozia-js](https://github.com/Mozia-Platform/mozia-js) | JavaScript/TypeScript SDK |
| [@mozia/react-native](https://github.com/Mozia-Platform/mozia-react-native) | React Native SDK |
| [mozia-ios](https://github.com/Mozia-Platform/mozia-ios) | Swift SDK for iOS/macOS |
| [mozia-android](https://github.com/Mozia-Platform/mozia-android) | Kotlin SDK for Android |
| [mozia-cli](https://github.com/Mozia-Platform/mozia-cli) | Command-line interface |
| [mozia-docs](https://github.com/Mozia-Platform/mozia-docs) | Documentation site |

---

## Documentation

📚 **[Full Documentation](https://mozia-platform.github.io/mozia-docs/)**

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

**Stack:** Laravel (PHP), React, PostgreSQL, Redis, Reverb, Queue Workers

---

## Getting Started

```bash
npm install @mozia/js
```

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
- [Report a bug](https://github.com/Mozia-Platform/mozia/issues/new?template=bug_report.md)
- [Request a feature](https://github.com/Mozia-Platform/mozia/issues/new?template=feature_request.md)

---

## License

Mozia is licensed under the **Apache License 2.0**. See [LICENSE](https://www.apache.org/licenses/LICENSE-2.0) for details.
