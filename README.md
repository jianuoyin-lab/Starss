# Starss

Starss is a private, local-first Personal Life OS for one person and one iPhone.

This repository is the clean foundation of the new Starss. The application currently provides only the product shell:

- Home
- Life
- Tools
- Settings
- one shared Starss AI Orb entry point
- independent navigation foundations for every top-level area

Feature implementation intentionally begins later. Read [`BOOK.md`](BOOK.md) before making any product or engineering decision, and record material changes in [`CHANGELOG.md`](CHANGELOG.md).

## Requirements

- Xcode 16 or later
- iOS 17 or later
- iPhone, Portrait

## Build

```bash
xcodebuild -project Starss.xcodeproj -scheme Starss \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' build
```

Starss currently has no third-party runtime dependencies, server, account system, analytics, or advertising.
