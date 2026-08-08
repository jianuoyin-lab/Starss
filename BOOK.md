# Starss Project Constitution

> **Authority:** Highest-level product and engineering specification
> **Product:** Starss
> **Status:** New foundation
> **Updated:** 2026-08-08

## 1. Purpose

Starss is a personal iPhone app for concentrating and understanding one person's digital life. It should help its owner see life clearly, remember what happened, prepare for what matters, and use practical tools without surrendering privacy or control.

This document is the single source of truth for Starss. Every implementation, design, test, dependency, and roadmap decision must conform to it. When code or an old conversation conflicts with this document, this document wins unless the Product Owner explicitly changes it.

## 2. What Starss Is

- A personal-only iPhone app.
- A local-first and privacy-first Personal Life OS.
- A calm place for time, health, finances, possessions, goals, memories, travel, files, OCR, and compatible media.
- An app where information is direct, understandable, beautiful, and under the user's control.
- A product that uses Apple-native frameworks first and narrowly chosen open-source libraries only when they solve a proven gap.

## 3. What Starss Is Not

- A social network or team product.
- A general-purpose chat app.
- A server-first account platform.
- A complex accounting ledger centered on daily manual bookkeeping.
- A professional video editor.
- A download assistant, BitTorrent client, magnet downloader, or universal downloader.
- A reason to add features that were not explicitly approved here.

## 4. Product Structure

The top-level navigation is fixed:

1. **Home**
2. **Life**
3. **Tools**
4. **Settings**

AI is not a fifth tab. Every major page exposes one consistent Starss AI Orb in the upper-right area. The Orb may understand the current page context, but it must not dominate the page or turn Starss into a chat destination.

Each top-level tab owns an independent navigation history. Shared presentation and navigation infrastructure should remain small, native, and testable.

## 5. Home

Home is for direct understanding, not a pile of every feature.

### Calendar

Calendar is the first core area of Home. It may bring together:

- dates;
- today's schedule;
- upcoming schedule;
- class schedules;
- work shifts;
- anniversaries;
- countdowns.

### Health

Health provides clear views of:

- sleep;
- heart rate;
- steps;
- health trends.

Other summaries may appear only when they preserve a clear hierarchy and do not turn Home into a dashboard wall.

## 6. Life

Life contains long-lived personal information.

### Finance

Finance emphasizes **import → automatic organization → analysis**, not manual daily bookkeeping.

Planned inputs and capabilities:

- WeChat bill import;
- Alipay bill import;
- CSV;
- XLSX;
- spending classification;
- spending statistics;
- AI-assisted spending analysis.

Imported financial facts must remain reviewable. AI may propose interpretations but may not silently alter authoritative source facts or commit ambiguous results without the user.

### Items

Items records purchased belongings, including:

- name;
- price;
- purchase date;
- usage duration.

### Goals

Goals may include:

- ordinary goals;
- money goals;
- countdowns;
- target amounts;
- daily progress;
- ring-based progress presentation.

Progress must inform rather than shame. Starss must not invent streak pressure.

### Memories

Memories may include:

- birthdays;
- anniversaries;
- special experiences;
- countdowns.

### Travel Tickets

Travel Tickets is a first-class Life capability for recording journeys as personal digital travel records.

The overview may show:

- total trips;
- cities visited;
- cumulative travel days;
- cumulative travel spending.

#### Upcoming

An upcoming trip may include destination, dates, budget, day-by-day plans, places, times, transportation, notes, and itinerary details.

Supported creation directions:

- **Manual:** create and edit directly.
- **Import:** recognize an existing plan from future supported text, image, screenshot, PDF, or structured-file sources.
- **AI:** generate, complete, adjust, route-optimize, or change the pace of a trip.

#### Completed

Completed trips are archived into a travel record containing the final itinerary, actual spending, photos, writing, and memories.

## 7. Tools

### Video

Video is a compatibility utility. Its purpose is to help media play reliably on iPhone through future capabilities such as:

- video import;
- container and codec inspection;
- video and audio codec detection;
- transcoding to an iPhone-compatible output;
- local playback and preview.

It must not expand into a complex editing suite.

### Files

Files may later provide classification, preview, and organization.

### OCR

OCR may later recognize screenshots and images, extract useful information, and convert unstructured content into reviewable Starss data.

## 8. Starss AI

Starss AI is a global interaction capability, not a destination and not an independent tab.

The shared Orb may use page context, for example:

- Calendar: understand tomorrow's schedule.
- Finance: explain a spending change.
- Travel: complete or refine one travel day.
- Video: explain why media is incompatible.

Rules:

- AI proposes; the user decides.
- AI must identify uncertainty and never pretend an operation succeeded.
- Authoritative imported facts stay immutable unless the user explicitly edits them.
- Personal content must not leave the device without a visible, informed action and a documented privacy boundary.
- Provider credentials belong in Keychain and must never enter source control or logs.
- Starss remains useful when AI is unavailable.
- The initial foundation implements only the Orb presentation boundary, not AI behavior.

## 9. UI and UX Principles

Every capability must be intuitive without losing beauty. Priority order:

1. information clarity;
2. direct operation;
3. explicit hierarchy;
4. visual quality;
5. motion and effects.

Visual spectacle must never reduce usability, contrast, accessibility, or comprehension.

### Liquid Glass

Starss may draw from Apple's Liquid Glass design ideas, especially for navigation, the tab bar, the AI Orb, floating controls, sheets, menus, popups, and important interaction layers.

Ordinary content prioritizes contrast, readability, and hierarchy. Entire pages must not become sheets of translucent glass.

### Starss Visual Language

Stars, trails, points of light, planets, and subtle glow may form a restrained brand language. A completed trip, goal, or important memory may become a Star, and a future **My Stars** view may form a personal star map.

Do not force stars into every icon. Standard actions such as Back, Delete, Edit, Search, and Share use recognizable SF Symbols first.

### Accessibility

- Support Dynamic Type and VoiceOver from the beginning.
- Respect Reduce Motion.
- Do not encode meaning only in color, animation, or shape.
- Keep core flows usable at the smallest supported iPhone width.
- First release is iPhone Portrait only.

## 10. Technical Principles

Preferred technologies:

- Swift;
- SwiftUI;
- Swift Concurrency;
- SwiftData or Core Data when persistence requirements are known;
- HealthKit;
- EventKit;
- AVFoundation;
- Photos;
- Vision;
- Apple-native frameworks before third-party libraries.

Starss is local-first. Do not introduce a server, account system, CloudKit, analytics, advertising, complex dependency-injection framework, or large dependency without a separate explicit decision in this document.

## 11. Architecture Principles

- Keep UI, parsing, networking, AI, file processing, and persistence out of one massive SwiftUI View.
- Use small feature views and straightforward boundaries.
- Keep view-local state local.
- Use shared environment dependencies only when they are truly application-wide.
- Prefer protocols or small adapters at external boundaries.
- Preserve independent loading, empty, failure, and permission states for independent modules.
- Use concurrency only where ownership and cancellation are clear.
- Avoid enterprise ceremony and speculative abstraction.
- Add a data model only when a defined feature needs persistence.

The right architecture is the simplest one that remains safe, testable, and maintainable.

## 12. Data and Privacy Rules

- The user owns their records.
- Data is local by default and exportable when persistence is introduced.
- Missing data is never displayed as zero.
- Permission prompts follow explanation and user intent.
- External failures remain local and visible.
- Migration failure must be visible and may never be replaced by an empty store.
- Destructive data actions require clear scope, confirmation, and recovery design.
- Never log credentials, health values, bill contents, private files, or personal text.

## 13. Open-Source Use Rules

Codex may research GitHub, Swift Package Manager packages, Apple sample code, and focused open-source libraries rather than recreating mature solutions without reason.

Before introducing any third-party project, record and review:

1. license;
2. recent maintenance;
3. iOS compatibility;
4. Swift compatibility;
5. project activity;
6. dependency size;
7. app-size impact;
8. privacy risk;
9. network requirements;
10. architectural fit.

Prefer MIT, Apache-2.0, BSD, and Apple official code. GPL, AGPL, LGPL, commercially restricted, or unclear licenses require an explicit risk decision before use.

Do not copy a large application into Starss. Prefer a focused, maintained library for one concrete problem.

## 14. Third-party Dependencies

None.

Every future dependency entry must include:

- name;
- repository URL;
- purpose;
- license;
- reason it is necessary.

Removing a dependency must update this section and `CHANGELOG.md`.

## 15. Codex Development Rules

Before any Starss task, Codex must:

1. read `BOOK.md` and `CHANGELOG.md`;
2. inspect the branch and working tree;
3. read relevant source and tests;
4. state the intended and excluded scope;
5. implement only approved behavior;
6. add tests that can fail for new behavior;
7. validate and report evidence honestly;
8. update the changelog for material changes.

Old chats are not product documentation. Good unapproved ideas may be suggested, not silently implemented.

Do not modify the Bundle ID, signing identity, persistent store path, Keychain service, entitlements, target, scheme, or Git history without explicit authorization and a rollback plan.

## 16. Roadmap

### Foundation — Current

- Clean Xcode and SwiftUI project.
- Home, Life, Tools, and Settings tabs.
- Independent navigation foundations.
- Shared Starss AI Orb presentation architecture.
- Root documentation and test foundations.
- No feature persistence and no third-party dependencies.

### Next: Product and Data Specifications

Before implementing a major capability, define its user outcome, data ownership, privacy boundary, empty/error states, accessibility behavior, tests, and rollback needs in this document.

### Recommended implementation order

1. Home Calendar foundation and date model.
2. Health read-only summaries and permission states.
3. Life data foundations for Items, Goals, and Memories.
4. Finance import feasibility and source qualification.
5. Travel Tickets data and manual workflow.
6. Tools feasibility work for Video, Files, and OCR.
7. Contextual AI only after each host feature has a complete non-AI workflow and explicit privacy contract.

Sequence may change only through an explicit update to this document.

## 17. Current State

- Product foundation only.
- Four top-level tabs exist.
- Shared AI Orb presentation boundary exists.
- Feature cards are honest placeholders.
- No Calendar, Health, Finance, Items, Goals, Memories, Travel, Video, Files, or OCR business implementation exists yet.
- No persistence schema exists.
- No third-party dependency exists.
- No server or account exists.

## 18. Known Issues

- Product-detail specifications and acceptance criteria still need to be written before feature implementation.
- Physical-device appearance, accessibility, and performance are not yet validated.
- The AI provider, privacy envelope, and model policy are intentionally undecided.
- Import formats and media-transcoding libraries are not yet qualified.
- The new icon and full visual identity are not yet designed.

## 19. Important Decisions

### 2026-08-08 — Full Restart

The Product Owner discarded the legacy Starss code, pages, assets, business logic, documentation, tests, dependencies, Git history, and GitHub history. The new project must not use the legacy architecture as a design reference.

### 2026-08-08 — Four Primary Areas

Home, Life, Tools, and Settings are the fixed first-level navigation. AI is a contextual Orb, not a fifth tab.

### 2026-08-08 — Foundation Boundary

The first execution creates only the application shell and project constitution. Complex feature work is explicitly deferred.
