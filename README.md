# PulseBoard

> **Track 01 · Here, Together** — Real-time incident war-room coordination built with **Flutter**, **Serverpod 4.2.0**, **PostgreSQL**, and **Serverpod Streams**.

Small engineering teams, hackathon crews, and event ops responders lose track of who is handling what during live incidents because updates get buried in flat chat threads. **PulseBoard** replaces noisy threads with a single shared war-room: instant 4-digit room codes, live severity sync, atomic task mutex locks, immutable audit timelines, backup handoffs, stale-lock recovery, QR join, and an interactive post-mortem replay.

DEMO VIDEO: https://drive.google.com/drive/folders/18eqghGOeQQ68x9mOIZADg-zl58YXsth-?usp=sharing
---

## Key Features

### Core War-Room MVP
1. **Instant Room Create / Join (`INC-XXXX`)**
   - Create a room with a unique 4-digit code (e.g., `INC-4021`) or join using either `4021`, `INC-4021`, or a `?room=INC-4021` deep link.
   - Zero login friction for rapid war-room onboarding; rejoining with the same display name restores your responder record.
2. **Live Severity Toggle + Immutable Audit Timeline**
   - Switch between `SEV-3` (slate/amber), `SEV-2` (orange), and `SEV-1` (crimson) with instant sync across all connected devices.
   - Every state change appends to an **append-only PostgreSQL `timeline_event` table** (no update/delete endpoints exposed).
3. **Claimable Action Queue with Real-Time Mutex Locking**
   - Task claiming uses a single **atomic conditional SQL `UPDATE`** (`WHERE status = 'open' AND "claimedById" IS NULL RETURNING "id"`).
   - Simultaneous taps from multiple devices serialize on PostgreSQL's row lock: one wins, the other immediately snaps to **`Claimed by [Name]`** with a conflict notice.
4. **Responder Presence & One-Tap "All Clear" Post-Mortem**
   - Live presence pills (`Investigating` / `Deploying Fix` / `All Clear`) visible to the whole room.
   - Declaring **All Clear** closes the room atomically, records the final audit event, and transitions **every connected device** simultaneously to the generated Post-Mortem Summary with one-click Markdown export.

### Real-Time Upgrades
5. **Pre-Loaded Incident Playbook Templates (1-Click Setup)**
   - **Database Outage** — Connection pool, slow queries & locks, replica lag, failover prep.
   - **Bad Deploy / Rollback** — Canary metrics, rollback tag, health checks, smoke tests.
   - **Event Ops / AV Failure** — Backup mic/audio, projector/HDMI feed, local slides, stage lead notify.
6. **Live "Request Backup / Take Over" Handoff**
   - Owners can tap **Request Backup** on any task they hold.
   - Teammates see a pulsing crimson alert banner (`"[Name] needs eyes on: [Task]"`) with a 1-tap **Take Over** button that transfers ownership atomically and logs `taskTransferred`.
7. **War-Room Heartbeat & Stale Lock Recovery**
   - Active clients emit a lightweight `heartbeat` every 8 seconds (and every action refreshes `lastSeenAt`).
   - If a responder disconnects for more than **15 seconds**, their avatar turns amber (`Disconnected`) and any task they hold exposes **Stale Lock · Reclaim**, verified server-side before atomically transferring ownership and logging `staleLockReclaimed`.
8. **One-Tap QR Code Join (`?room=INC-XXXX`)**
   - Compact QR icon in the war-room hero header opens a scannable `qr_flutter` modal with the live invite link and room code.
   - Opening `?room=INC-XXXX` automatically selects **Join Room** and pre-fills the 4 digits on `RoomLobbyScreen`.
9. **Interactive Incident Replay Scrubber**
   - On `PostMortemScreen`, use **Play / Pause** or drag the timeline slider to reconstruct the exact room state (severity badge, claimed/completed counts, elapsed `MM:SS`, and highlighted audit event) purely client-side.

---

## Tech Stack & Architecture

- **Backend:** Serverpod `4.2.0` (`pulseboard_server`)
  - **ORM & Migrations:** PostgreSQL tables (`incident_room`, `responder`, `action_task`, `timeline_event`) defined in `.spy.yaml` models.
  - **Real-Time Sync:** Typed Serverpod Streams via `watchRoom(String roomCode) -> Stream<RoomEvent>` backed by `session.messages` per-room channels (`room:<INC-XXXX>`).
  - **Concurrency:** Transactional atomic conditional SQL `UPDATE ... RETURNING "id"` for `claimTask`, `releaseTask`, `completeTask`, `requestBackup`, `takeOverTask`, `reclaimStaleTask`, and `triggerAllClear`. All broadcasts emit **after** transaction commit.
- **Generated Client:** `pulseboard_client` (zero hand-edited generated files).
- **Frontend:** Flutter (`pulseboard_flutter`) with a **Dark Obsidian-to-Emerald Hero Header (`#030D0B` → `#07241D` → `#0C3B2F`) + Floating White Bento Cards (`#F4F6F8` canvas)** aesthetic.
  - Typography: `Plus Jakarta Sans` + `JetBrains Mono` (`google_fonts`).
  - QR generation: `qr_flutter`.
  - Responsive layouts for desktop/browser command view and mobile tab view.

---

## Project Structure

```text
pulseboard/
├── pulseboard_server/
│   ├── lib/src/incident/
│   │   ├── incident_endpoint.dart      # RPCs, atomic mutex SQL, heartbeat, watchRoom stream
│   │   └── models/                     # .spy.yaml enums, tables, DTOs, exception, RoomEvent
│   ├── migrations/                     # PostgreSQL migrations (MVP + v2 upgrades)
│   └── scloud.yaml                     # Serverpod Cloud project configuration
├── pulseboard_client/                  # Auto-generated typed Dart client & protocol models
└── pulseboard_flutter/
    └── lib/
        ├── main.dart                   # PulseBoardApp entry & animated screen routing
        ├── theme/pulseboard_theme.dart # Semantic tokens, hero gradients, typography helpers
        ├── state/pulseboard_controller.dart # Stream sync, reconnect, heartbeat & staleness state
        ├── widgets/pulse_widgets.dart  # HeroBannerBackdrop, BentoCard, Arc gauge, avatars
        └── screens/
            ├── room_lobby_screen.dart  # Floating 3-card hero entry, playbooks, ?room= deep link
            ├── war_room_screen.dart    # KPI bento row, QR modal, backup banner, queue & timeline
            └── post_mortem_screen.dart # Resolved summary, KPIs, replay scrubber, Markdown export
```

---

## 3-Minute Live Demo Flow (2 Devices)

1. **Create & Join (0:00–0:35):** Device A picks a playbook (e.g., *Database Outage*), creates a room (`INC-XXXX`) as *Alex*, and taps the **QR icon**. Device B scans the link (auto-fills `?room=INC-XXXX`) and joins as *Maya*.
2. **Severity & Mutex Locks (0:35–1:20):** Device A escalates **`SEV-3` → `SEV-1`**. Device B shifts color and logs the event live. Both devices claim tasks — locked tasks immediately display **`Claimed by [Name]`** on the other screen.
3. **Backup Handoff (1:20–1:55):** *Alex* taps **Request Backup** → *Maya* gets the pulsing crimson alert banner and taps **Take Over** to transfer the lock atomically.
4. **Stale Lock Recovery (1:55–2:25):** Close Device B while holding a task; after 15 seconds, Device A sees the amber `Disconnected` dot and **Stale Lock · Reclaim** button.
5. **All Clear & Replay (2:25–3:00):** Tap **All Clear** → both devices transition straight to `PostMortemScreen`. Press **Play** on the **Replay Timeline** scrubber and copy the Markdown summary.

---

## Running Locally

This project is configured for **Serverpod App Studio** (manages PostgreSQL, Serverpod runner, codegen, and Flutter live preview automatically).

For manual CLI verification:

```sh
# 1. Server codegen & analysis
cd pulseboard_server
serverpod generate
dart analyze

# 2. Apply migrations (when PostgreSQL is running)
dart run bin/main.dart --apply-migrations --role maintenance

# 3. Client & Flutter analysis
cd ../pulseboard_client && dart analyze
cd ../pulseboard_flutter && flutter analyze
```

---

## Deployment

Configured for **Serverpod Cloud** in [`pulseboard_server/scloud.yaml`](pulseboard_server/scloud.yaml) (`projectId: "pulseboard"`). Publish directly from **Serverpod App Studio → Publish to Cloud**.
