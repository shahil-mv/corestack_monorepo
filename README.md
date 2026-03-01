# 🚀 CoreStack Monorepo

**A scalable, battle-tested Flutter workspace powered by Melos, featuring decoupled Clean Architecture packages and automated CI/CD.**

This repository reflects best practices refined over **5+ years of professional Flutter and Dart development**, focusing on code reuse, maintainability, and automated quality assurance at scale.

## 🌟 Key Highlights

* **Monorepo Architecture**: Powered by [Melos](https://melos.invertase.dev/), managing multiple interconnected applications and shared functional packages with ease.
* **Strict Clean Architecture**: Adheres to Robert C. Martin's Clean Architecture principles, enforcing the separation of concerns across Domain, Data, and Presentation layers.
* **Test-Driven Development (TDD)**: Comprehensive testing setup leveraging `mocktail` and `bloc_test`, ensuring utmost confidence in business logic.
* **Predictable State Management**: Utilizes the `flutter_bloc` pattern for robust, reactive, and highly scalable state handling.
* **Developer Velocity**: Includes custom [Mason](https://pub.dev/packages/mason) bricks to instantly scaffold features with automated boilerplate, test templates, and internally wired dependencies.
* **Automated CI/CD**: Pre-configured GitHub Actions pipeline for bootstrapping, parallel formatting, advanced linting, and continuous testing.

---

## 🏗️ Project Structure

The workspace is intelligently divided into autonomous but interoperable modules to maximize code sharing and feature isolation:

### 📱 Applications (`apps/`)
* **`user_app/`**: The primary customer-facing Flutter mobile application designed for iOS and Android.
* **`admin_dashboard/`**: The internal back-office Flutter web application for administrators.

### 📦 Shared Packages (`packages/`)
* **`core_ui/`**: Centralized Design System containing standard Colors, Typography, and Reusable Widgets.
* **`core_network/`**: Robust networking layer wrapping `dio` with unified error handling, intercepts, and strongly typed responses.
* **`core_auth/`**: Shared authentication features, tokens, and session management logic.
* **`shared_models/`**: Common Data Transfer Objects (DTOs) and independent Domain Entities.
* **`core_utils/`**: A utility belt of essential extensions, string validators, and application-wide constants.

---

## ⚙️ Architectural Choices & Philosophy

### 1. Why a Monorepo?
As applications scale, sharing business logic, networking configurations, and UI components across different target platforms (e.g., a customer mobile app vs. a web admin panel) becomes a massive bottleneck in multi-repo setups. Using Melos allows us to:
- Share code natively via local path dependencies without publishing to generic artifact registries.
- Execute workspace commands globally (`melos run analyze`, `melos run test`).
- Assert strict version uniformity across all packages, avoiding the "dependency hell" of mismatched package environments.

### 2. Clean Architecture + BLoC
Features are strictly layered to allow for decoupled testing and agnostic UI updates:
- **Domain Layer**: Pure Dart logic. Contains Entities, abstract Repository interfaces, and UseCases. Represents the ultimate source of truth, completely agnostic of Flutter.
- **Data Layer**: Concrete API clients, persistent local databases, Models (with standard JSON serialization), and Repository Implementations.
- **Presentation Layer**: Flutter UI components and BLoC classes. This layer acts purely as a visualizer of the states emitted by UseCases.

### 3. Hyper-Productive Code Generation
Writing manual Clean Architecture boilerplate is fundamentally error-prone and time-consuming. This repository addresses this directly with a custom internal Mason brick (`bricks/feature`) that flawlessly scaffolds:
- The exact required directory structure (`domain`, `data`, `presentation`).
- BLoC setups injected with corresponding Events and States.
- Dependency-injected concrete Repositories and base UseCases.
- Perfectly mirrored TDD templates for instantaneous `mocktail`-powered tests right out of the box.

---

## 🚀 Getting Started

### Prerequisites
* Flutter SDK
* Dart SDK
* [Melos](https://pub.dev/packages/melos) (`dart pub global activate melos`)
* [Mason CLI](https://pub.dev/packages/mason_cli) (`dart pub global activate mason_cli`)

### Setup Workspace
Initialize the monorepo and link all local packages automatically:
```bash
melos bootstrap
```

### Run Automated Checks & Tests
Validate the entire workspace—apps and packages alike—with a unified command:
```bash
melos run analyze
melos run test
```

### Scaffold a New Feature
Need a new feature? Let Mason handle the structural heavy lifting:
```bash
# Navigate to the target app or package
cd apps/user_app 

# Generate a feature with matching project paths
mason make feature --name onboarding --project_name user_app
```

---

## 👨‍💻 About This Repository

This template was engineered to serve as a high-end benchmark for enterprise-grade Flutter development. It prioritizes stability, safely decoupled modules, and uncompromising code quality—architectural principles I have passionately championed and implemented throughout my career.


Built with ❤️ by Mohammed Shahil