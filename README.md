<div align="center">

# Eejar

**A swipe-based rental app that matches landlords with tenants**

![Flutter](https://img.shields.io/badge/Flutter-3.29+-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.7+-0175C2?logo=dart&logoColor=white)
![Status](https://img.shields.io/badge/status-UI_prototype-orange)

</div>

---

<p align="center">
  <a href="docs/demo.gif"><img src="docs/demo.gif" alt="Eejar: onboarding, swiping on tenant profiles and publishing a property" width="260"></a>
  <br>
  <b><a href="https://github.com/iiakremii/swiping-eejar-clean/raw/main/docs/demo.mp4">Download the full-quality video</a></b> (23 seconds, no sound)
</p>

## Overview

*Eejar* means "rent". The app replaces long lists of rental files with a simple gesture: a landlord swipes right on a tenant profile they like and left on one they don't. Landlords can also publish a property and follow their matches. The interface is in French and the sample locations are in Tunis.

> [!NOTE]
> This is a **front-end prototype**. It runs on sample data stored in the app and is not connected to a server, so nothing is saved after you close it.

## Features

| Area | What you can do |
|---|---|
| **Onboarding** | Three animated introduction pages |
| **Swipe** | Like, dislike or go back to the previous profile, by gesture or button |
| **Guided start** | A tutorial overlay shows the gestures on the swipe screen |
| **Properties** | See your properties as available or rented, and filter them |
| **New listing** | Publish a property with a five-step form |
| **Matches** | Follow matched tenants and open their profile |
| **Profile** | Edit your information, choose an identity document, see how complete your profile is |
| **Settings** | Email, phone, password, notifications and account options |

## Navigation

```mermaid
flowchart TD
  A["Onboarding"] --> H["Home with bottom bar"]
  H --> T1["Home<br/>My properties"]
  H --> T2["Profile"]
  H --> T3["Swipe<br/>default tab"]
  H --> T4["Match<br/>My matches"]
  H --> T5["Settings"]
  T1 --> L["Publish a listing"]
  T4 --> D["Tenant details"]
```

### Publishing a property

```mermaid
flowchart LR
  A["1. Photos, title<br/>description"] --> B["2. Location<br/>governorate, delegation, postcode"]
  B --> C["3. Property<br/>type, floor, rooms, area"]
  C --> D["4. Conditions<br/>rent and deposit"]
  D --> E["5. Optional criteria<br/>condition, internet, nearby services"]
  E --> F(["Publish"])
```

### How a swipe works

```mermaid
stateDiagram-v2
  [*] --> Loading
  Loading --> Card: profiles ready
  Card --> Liked: swipe right
  Card --> Disliked: swipe left
  Liked --> Card: next profile
  Disliked --> Card: next profile
  Card --> Card: rewind
  Card --> Empty: no profiles left
```

## Architecture

```mermaid
flowchart TB
  M["main.dart<br/>theme and first screen"] --> S["screens/"]
  S --> W["widgets/<br/>cards, buttons, navigation"]
  S --> P["providers/<br/>ProfileProvider"]
  S --> D["data/<br/>mock_profiles.dart"]
  D --> MO["models/<br/>UserProfile"]
  S --> U["utils/<br/>AppColors"]
  W --> U
```

State is local to each screen, except the profile form, which uses `provider`. `UserProfile` already has `fromJson` and `toJson`, so sample data can later be replaced by an API.

## Getting started

**You need:** the [Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart 3.7.2 or newer, and a phone or an emulator.

```bash
git clone https://github.com/iiakremii/swiping-eejar-clean.git
cd swiping-eejar-clean
flutter pub get
flutter run
```

To build an Android package: `flutter build apk`.

| Package | Use |
|---|---|
| `provider` | Profile form state |
| `percent_indicator` | Profile completion |
| `concentric_transition` | Onboarding animation |
| `tutorial_coach_mark` | Guided tour |

## Project structure

```text
lib/
  main.dart           Entry point and theme
  screens/            Onboarding, profile, listing form, matches, settings
  screens/swipe/      Home shell and swipe screen
  widgets/swipe/      Swipe card, action buttons, tags
  widgets/navigation/ Bottom bar
  models/  providers/  data/  utils/
assets/               Images and icons
```

## Roadmap

- [ ] Connect to a server for accounts, listings and matches
- [ ] Save data on the device
- [ ] Upload real photos and documents
- [ ] Messaging between landlord and tenant
- [ ] Remove `lib/widgets/onboarding_widget.dart`, which is unused and has a broken import
- [ ] Add tests for the swipe logic
