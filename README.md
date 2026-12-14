<div align="center">

<img src="screenshots/WeatherSnap_Logo.png" width="132" alt="WeatherSnap Logo" />

# WeatherSnap — Snap The Weather

**Live crowd weather & field notes with real-time camera evidence.**

<p>
  <a href="https://play.google.com/store/apps/details?id=com.kunal.weathersnap">
    <img src="https://img.shields.io/badge/Google_Play-Download_WeatherSnap-C5E84A?style=for-the-badge&logo=google-play&logoColor=C5E84A&labelColor=14241B" alt="Download WeatherSnap on Google Play" />
  </a>
  <a href="https://web-weather-snap.vercel.app">
    <img src="https://img.shields.io/badge/Website-WeatherSnap_Web-165C38?style=for-the-badge&logo=vercel&logoColor=F4F6EE&labelColor=14241B" alt="WeatherSnap Official Website" />
  </a>
  <a href="https://kavtors.vercel.app/">
    <img src="https://img.shields.io/badge/By-KAVTORS-C5E84A?style=for-the-badge&labelColor=14241B" alt="By KAVTORS" />
  </a>
</p>

<p>
  <img src="https://img.shields.io/badge/Android-7.0%2B-C5E84A?style=flat-square&logo=android&logoColor=C5E84A&labelColor=14241B" alt="Android 7.0+" />
  <img src="https://img.shields.io/badge/Kotlin-Jetpack_Compose-165C38?style=flat-square&logo=kotlin&logoColor=C5E84A&labelColor=14241B" alt="Kotlin Jetpack Compose" />
  <img src="https://img.shields.io/badge/Supabase-Realtime_%2B_Storage-1B452E?style=flat-square&logo=supabase&logoColor=C5E84A&labelColor=14241B" alt="Supabase Realtime and Storage" />
  <img src="https://img.shields.io/badge/Privacy-Anonymous_%7C_48h_Feed-165C38?style=flat-square&labelColor=14241B" alt="Anonymous Privacy and 48h Rolling Feed" />
</p>

</div>

---

## Why WeatherSnap Is Different

Most weather apps rely strictly on regional algorithmic models that tell you it is "Partly Cloudy" from a satellite grid kilometers away—completely missing a sudden neighborhood cloudburst, dense street-level fog, or heavy local smog happening right outside.

WeatherSnap bridges real-time numerical forecasts with verified, ground-truth camera evidence from people on the ground:

- **Live In-App Camera Proof**: Built around a dedicated CameraX viewfinder for live sky capture—eliminating recycled gallery uploads or generic stock imagery.
- **Hyper-Fresh 48-Hour Rolling Feed**: Weather changes fast. Public community reports automatically retain only **Today and Yesterday** with live cross-device sync and automated cloud cleanup, keeping every sky photo current.
- **Zero-Friction Anonymous Access**: No sign-up walls, emails, phone numbers, or passwords. Anonymous authentication lets you check live conditions, publish observations, and manage your reports immediately.
- **Dual Persistence (Live Cloud + Permanent Offline Journal)**: Public cloud posts expire automatically after 48 hours, while your personal saved weather logs and high-resolution sky captures remain permanently stored offline on-device via Room.

---

## Features

- **Branded Splash Screen**: Atmospheric dark-botanical launch screen with `"From KAVTORS"` attribution.
- **Live Meteorological Telemetry**: Real-time temperature, WMO weather conditions, humidity, wind speed, and atmospheric pressure powered by Open-Meteo.
- **City Search & Autocomplete**: Debounce-assisted global geocoding search with automatic last-queried city restoration.
- **Camera Evidence Capture**: Custom lifecycle-bound CameraX viewfinder with dynamic capture/retake states and smart image compression.
- **Local Saved Reports**: Offline-first Room persistence storing permanent reverse-chronological field notes and photo evidence.
- **Community Reports Feed (48-Hour Rolling Window)**: City-filtered crowd weather reports backed by Supabase Realtime, with one-tap author deletion in **My Reports**.
- **Full-Screen Photo Viewer**: High-resolution image preview dialog with smooth pinch-to-zoom and dismiss gestures.
- **Material 3 Botanical Design System**: High-contrast dark forest (`#0C1710`) and lime accent (`#C5E84A`) palette built for clean readability.

---

## Screenshots

<p align="center">
  <img src="screenshots/SplashScreen.jpg" width="220" alt="Splash Screen"/>
  <img src="screenshots/homeScreen.jpg" width="220" alt="Home Screen"/>
  <img src="screenshots/CreateWeather.jpg" width="220" alt="Create Weather Report"/>
</p>

<p align="center">
  <b>Branded Splash</b> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
  <b>Home Screen</b> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
  <b>Capture & Report</b>
</p>

<p align="center">
  <img src="screenshots/Reports.jpg" width="220" alt="Local Saved Reports"/>
  <img src="screenshots/AllReports.jpg" width="220" alt="Community Reports Feed"/>
  <img src="screenshots/MyCommunityReports.jpg" width="220" alt="My Community Reports"/>
</p>

<p align="center">
  <b>Saved Reports (Room)</b> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
  <b>Community Feed (Realtime)</b> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
  <b>My Reports Management</b>
</p>

---

## Tech Stack & Architecture

| Layer / Concern | Technology | Notes |
|---|---|---|
| **Platform & SDK** | Android (minSdk `24`, targetSdk `36`) | Single-Activity Compose navigation |
| **Language & Codegen** | Kotlin `2.2.10` + KSP | Modern Android Development |
| **UI Framework** | Jetpack Compose (BOM `2026.02.01`) | Material 3 Dark Botanical theme, edge-to-edge |
| **Architecture** | MVVM + Clean Architecture | Repository pattern, unidirectional `StateFlow` |
| **Dependency Injection** | Dagger Hilt `2.58` | Singleton scope, `@AndroidEntryPoint` |
| **Local Persistence** | Room `2.6.1` + SharedPreferences | Offline SQLite ORM with reactive `Flow` queries |
| **Camera Integration** | CameraX `1.4.1` | Custom lifecycle-bound in-app camera capture |
| **Remote Weather API** | Retrofit `2.11.0` + OkHttp `4.12.0` | Open-Meteo forecast and geocoding |
| **Cloud Community Backend** | Supabase Kotlin SDK `3.1.1` | Anonymous Auth, PostgREST, Storage, Realtime & RLS |
| **Image Loading** | Coil Compose `2.7.0` | Asynchronous image decoding and caching |

---

## Project Structure

```text
WeatherSnap/
├── app/src/main/java/com/example/weathersnap/
│   ├── di/                 # Hilt dependency injection module
│   ├── data/
│   │   ├── local/          # Room Database, DAOs, Entities, SharedPreferences
│   │   ├── remote/         # Retrofit Open-Meteo API, Supabase Auth & DTOs
│   │   ├── repository/     # Weather & Supabase Community Report repositories
│   │   └── util/           # Image downsampling & compression utilities
│   ├── domain/
│   │   ├── model/          # Weather, City, and CommunityReport domain models
│   │   └── repository/     # Domain repository interfaces
│   ├── presentation/
│   │   ├── camera/         # CameraScreen (in-app CameraX viewfinder)
│   │   ├── common/         # FullScreenPhotoViewerDialog & shared UI components
│   │   ├── community/      # CommunityReportsScreen, MyReportsScreen & ViewModels
│   │   ├── create_report/  # CreateReportScreen & ViewModel
│   │   ├── reports/        # SavedReportsScreen & ViewModel (Local Room)
│   │   ├── splash/         # SplashScreen ("From KAVTORS")
│   │   └── weather/        # WeatherScreen & ViewModel (Home)
│   └── ui/theme/           # Botanical Color tokens, Typography, Material 3 Theme
└── supabase/
    ├── 01_community_reports_schema.sql
    ├── 02_storage_setup.sql
    └── 03_rolling_retention_setup.sql
```

---

## Getting Started

### 1. Configure Local Properties

Create or update `local.properties` in the project root:

```properties
sdk.dir=/path/to/your/android/sdk
SUPABASE_URL=[https://your-project-id.supabase.co](https://your-project-id.supabase.co)
SUPABASE_PUBLISHABLE_KEY=your-supabase-publishable-key
```

### 2. Setup Supabase Backend (Optional for Community Reports)

Execute the SQL scripts in `supabase/` inside your Supabase SQL Editor in order:
1. `supabase/01_community_reports_schema.sql` — Database table, indexes, and RLS policies
2. `supabase/02_storage_setup.sql` — Storage bucket `report-photos` and access policies
3. `supabase/03_rolling_retention_setup.sql` — 48-hour rolling retention & expiration-aware cleanup policies

Detailed setup instructions are available in [`supabase/SETUP_INSTRUCTIONS.md`](supabase/SETUP_INSTRUCTIONS.md).

### 3. Build, Test & Run

```bash
# Run unit tests
./gradlew testDebugUnitTest

# Assemble debug APK
./gradlew assembleDebug
```

Install the debug APK on your device or emulator:

```bash
adb install app/build/outputs/apk/debug/app-debug.apk
```

---

## Links & Support

- **Google Play Store:** [Download WeatherSnap — Snap The Weather](https://play.google.com/store/apps/details?id=com.kunal.weathersnap)
- **Official Website:** [WeatherSnap — web-weather-snap.vercel.app](https://web-weather-snap.vercel.app)
- **Privacy Policy:** [web-weather-snap.vercel.app/privacy](https://web-weather-snap.vercel.app/privacy)
- **Developer Brand:** [KAVTORS — Building Modern Digital Products](https://kavtors.vercel.app/)
- **Support Contact:** `kavtors7@gmail.com`

> *Note: WeatherSnap combines live Open-Meteo meteorological data with crowd-sourced sky photography. Public community reports expire automatically on a 48-hour rolling window, while saved reports remain stored locally on your device.*

---

## Attributions & Copyright

- Meteorological forecasts and global geocoding data provided by [Open-Meteo](https://open-meteo.com/).
- Realtime community database, anonymous authentication, and photo storage powered by [Supabase](https://supabase.com/).

**Copyright © 2026 KAVTORS (Kunal). All rights reserved.**
