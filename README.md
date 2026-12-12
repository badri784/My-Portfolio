# Ahmed Salah Elbadri — Flutter Web Portfolio

![Flutter](https://img.shields.io/badge/Flutter-Web-02569B?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%3E%3D3.3.0-0175C2?style=flat-square&logo=dart&logoColor=white)
![State Management](https://img.shields.io/badge/State%20Management-BLoC%20%2F%20Cubit-6C63FF?style=flat-square)

Personal developer portfolio built with **Flutter Web**, showcasing my mobile development projects, technical skills, education, and contact channels with a clean, responsive UI.

> *"I build scalable cross-platform mobile apps with Flutter, Clean Architecture and Bloc / Riverpod — from REST integration and pagination to offline handling and performance tuning."*

---

## Features

- **Responsive Layout** — Adapts seamlessly across desktop, tablet, and mobile viewports (`lib/core/utils/responsive.dart`).
- **Dynamic Light & Dark Themes** — Circular reveal theme transition via `animated_theme_switcher` + `ThemeCubit` and a custom color palette (`AppPalette` & `AppTheme`).
- **Smooth Section Navigation & Reveal Animations** — Scroll-to-section navigation (`section_keys.dart`) paired with viewport-triggered reveal animations using `visibility_detector`.
- **Modular Portfolio Sections**:
  - **Hero** — Introduction, key stats row, and framed developer portrait card.
  - **Projects** — Showcases featured apps (*Mo'men*, *Pray in Time*, *ChefMate*, *Rick & Morty Explorer*, *Expenses Tracker*) with tech stacks and highlights.
  - **Skills** — Categorized technical skill groups.
  - **Education** — Academic background and credentials.
  - **Contact** — Zero-backend inquiry form with project focus chips, pre-filled `mailto:` launch, and one-click email copy to clipboard (`ContactCubit`).
  - **Footer & Back-to-Top** — 3-column responsive footer with brand tagline, social links (GitHub, LinkedIn, Email, WhatsApp), copyright, and a floating `ScrollToTopButton`.

---

## Tech Stack

| Category | Technology / Package | Purpose |
| --- | --- | --- |
| **Framework** | Flutter (Web) | Cross-platform UI toolkit |
| **Language** | Dart (`>=3.3.0 <4.0.0`) | Application logic |
| **State Management** | `flutter_bloc` (`^8.1.6`) | `ThemeCubit` & `ContactCubit` |
| **Theme Transition** | `animated_theme_switcher` (`^2.0.10`) | Circular reveal theme transition |
| **Icons** | `font_awesome_flutter` (`^11.0.0`) | Brand icons (GitHub, LinkedIn, Email, WhatsApp) |
| **Typography** | `google_fonts` (`^6.2.1`) | Custom font styling |
| **External Links** | `url_launcher` (`^6.3.0`) | Opening GitHub, LinkedIn, and `mailto:` links |
| **Scroll Detection** | `visibility_detector` (`^0.4.0+2`) | Viewport-based reveal animations |
| **Linting** | `flutter_lints` (`^4.0.0`) | Static analysis & Dart best practices |

---

## Architecture

The project follows a **feature-first modular structure**, keeping shared utilities/design tokens in `core/` and self-contained sections in `features/`:

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   │   └── app_info.dart           # Personal info, bio & social links
│   ├── theme/
│   │   ├── app_palette.dart        # Custom light & dark color tokens
│   │   ├── app_theme.dart          # ThemeData configuration
│   │   └── theme_cubit.dart        # Light / Dark mode state
│   ├── utils/
│   │   ├── responsive.dart         # Breakpoint helpers
│   │   ├── section_keys.dart       # Smooth scroll section anchors
│   │   └── url_helper.dart         # External URL & mailto launcher
│   └── widgets/                    # Shared UI components (AppButton, Reveal, TagChip, ThemeSwitch, ...)
└── features/
    ├── home/                       # Main scaffold, NavBar, AppFooter, SocialIconButton & ScrollToTopButton
    ├── hero/                       # Hero section, StatsRow & ProfilePhotoCard
    ├── projects/                   # ProjectModel, ProjectsData & ProjectCard
    ├── skills/                     # SkillsData & SkillGroupCard
    ├── education/                  # EducationData & InfoCard
    └── contact/                    # ContactCubit, ContactState, ContactForm & FocusChip
```

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (with Dart `>=3.3.0`)
- Chrome (or any Chromium-based browser for local web debugging)

### Run Locally

```bash
git clone https://github.com/badri784/My-Portfolio.git
cd My-Portfolio
flutter pub get
flutter run -d chrome
```

### Build & Deploy

```bash
flutter build web --release
```

The production bundle will be generated in `build/web/` and can be hosted directly on **GitHub Pages**, **Netlify**, **Vercel**, or **Firebase Hosting**.

---

## Connect

- **GitHub:** [github.com/badri784](https://github.com/badri784)
- **LinkedIn:** [linkedin.com/in/ahmed-salah-G63](https://www.linkedin.com/in/ahmed-salah-G63/)
- **Email:** [Aelbadri23@gmail.com](mailto:Aelbadri23@gmail.com)
