# Adstacks Media — Office Dashboard

A responsive office dashboard built with **Flutter** (Web first), recreated from a provided design. It features a projects overview, top creators, an overall performance chart, a calendar with today's birthdays & anniversaries, light/dark themes, and dedicated tabs for Employees, Attendance, Summary, and Information.

Built as a Flutter Developer task: design from an image, make it fully responsive (mobile, tablet, web), and deploy to Vercel.

## Screenshots

### Light mode

![Dashboard — light mode](docs/screenshots/dashboard-light.png)

### Dark mode

![Dashboard — dark mode](docs/screenshots/dashboard-dark.png)

![Dashboard — dark mode with performance chart](docs/screenshots/dashboard-dark-chart.png)

## Features

- **Pixel-faithful dashboard** — sidebar, top bar, hero "Top Rating Project" card, All Projects, Top Creators, and an "Over All Performance" line chart.
- **Right info panel** — dark calendar card plus Today's Birthday and Anniversary cards.
- **Working navigation** — the sidebar switches between Home, Employees, Attendance, Summary, and Information, each with its own content and animated transitions.
- **Light & dark mode** — toggle from the top bar; the whole UI cross-fades via a theme-aware color palette.
- **Fully responsive**
  - Desktop: sidebar + content + right panel
  - Tablet: sidebar inline, right panel stacks below
  - Mobile: sidebar moves into a drawer, sections stack
- **Charts** — line chart (performance) and bar chart (weekly attendance) via `fl_chart`.

## Tech Stack

| Concern | Choice |
| --- | --- |
| Framework | Flutter (Dart) |
| State management | `flutter_bloc` (Bloc + Cubit) |
| Charts | `fl_chart` |
| Fonts | `google_fonts` (Poppins) |
| Value equality | `equatable` |
| Formatting/dates | `intl` |

**SDK:** Flutter `3.41.6` (Dart `3.11.4`), pinned via [`fvm`](https://fvm.app) in `.fvmrc`.

## Architecture

The project follows **Clean Architecture**, split into `core` (shared) and a `dashboard` feature with `domain`, `data`, and `presentation` layers.

```
lib/
├── core/
│   ├── responsive/        # breakpoints + helpers (mobile/tablet/desktop)
│   └── theme/             # AppColors, AppPalette (ThemeExtension), AppTheme, ThemeCubit
└── features/dashboard/
    ├── domain/            # entities, repository contract, use cases
    │   ├── entities/
    │   ├── repositories/
    │   └── usecases/
    ├── data/              # mock datasource + repository implementation
    │   ├── datasources/
    │   └── repositories/
    └── presentation/      # UI layer
        ├── bloc/          # DashboardBloc + NavigationCubit
        ├── pages/         # DashboardPage (responsive layout)
        └── widgets/       # sidebar, top bar, cards, chart, calendar, tabs/
```

**Data flow:** `DashboardLocalDataSource` (sample data) → `DashboardRepositoryImpl` → `GetDashboardData` use case → `DashboardBloc` → UI. Dependencies are wired with simple manual injection in `main.dart`.

> Note: dashboard data is currently mock/sample data. Swapping in a real API only requires a new data source behind the existing `DashboardRepository` contract — the UI and domain layers stay unchanged.

## Getting Started

### Prerequisites

- Flutter `3.41.x` (Dart `>= 3.11.1`). Using `fvm` is recommended since the version is pinned.

### Setup

```bash
# (Recommended) install the pinned SDK
fvm install

# Fetch dependencies
fvm flutter pub get
```

If you don't use `fvm`, replace `fvm flutter` with `flutter` (ensure your Flutter ships Dart >= 3.11.1).

### Run

```bash
# Web (Chrome)
fvm flutter run -d chrome

# Other platforms
fvm flutter run
```

### Analyze & test

```bash
fvm flutter analyze
fvm flutter test
```

## Build for Web

```bash
fvm flutter build web --release
# Output: build/web
```

## Deploy to Vercel

The repo includes a `vercel.json` that serves the prebuilt `build/web` as a static site:

```json
{
  "outputDirectory": "build/web",
  "cleanUrls": true,
  "rewrites": [{ "source": "/(.*)", "destination": "/index.html" }]
}
```

Steps:

```bash
# 1. Build the web bundle
fvm flutter build web --release

# 2. Install the Vercel CLI (one time)
npm install -g vercel

# 3. Log in (one time)
vercel login

# 4. Preview deploy, then promote to production
vercel
vercel --prod
```

Re-run `fvm flutter build web --release` before deploying whenever you change code, since this flow ships the already-built `build/web` output.

> The app loads sample avatar images from `pravatar.cc`, so the deployed site needs internet access for those to render.

## Project Scripts (handy commands)

```bash
fvm flutter pub get                 # install deps
fvm flutter run -d chrome           # run on web
fvm flutter analyze                 # static analysis
fvm flutter build web --release     # production web build
```

## License

This project was created as a developer assessment task and is provided as-is.
