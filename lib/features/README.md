# Feature-First Clean Architecture Guide

Each business feature lives in its own isolated directory under `lib/features/<feature_name>/` and is separated into three layers:

```text
lib/features/<feature_name>/
├── data/
│   ├── datasources/    # Remote / local data sources (throws AppException subclasses)
│   ├── models/         # DTOs / serialization models mapping to/from domain entities
│   └── repositories/   # Implementations of domain repository contracts (maps exceptions -> Failure)
├── domain/
│   ├── entities/       # Pure Dart domain models
│   ├── repositories/   # Abstract repository interfaces (contracts only)
│   └── usecases/       # Single-purpose application actions implementing UseCase<T, Params>
├── presentation/
│   ├── bloc/           # BLoCs / Cubits and their Events / States
│   ├── pages/          # Feature route screens
│   └── widgets/        # Feature-scoped UI widgets
└── <feature_name>_injection.dart  # Modular GetIt registration called from lib/app/di/injection_container.dart
```

## Dependency Rules

- **Domain** depends only on `dart:*`, `core/`, and pure Dart packages (no Flutter UI, no `data/`, no `presentation/`).
- **Data** depends on `domain/` and `core/`, and implements `domain/repositories/` contracts.
- **Presentation** depends on `domain/` and `core/` (plus `shared/`), and interacts with domain via UseCases and BLoC/Cubit — never importing `data/` directly.
- Cross-feature coupling should be avoided; shared UI belongs in `lib/shared/` and shared utilities belong in `lib/core/`.

Copy `lib/features/_template/` as a starting scaffold when creating a new feature.

