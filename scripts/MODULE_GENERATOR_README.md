# Module Generator Script

## Overview

Shell script untuk generate module/package baru di Flutter modular monorepo QCSHARP Mobile dengan struktur lengkap, locale setup, router configuration, dan automatic melos integration.

## Usage

```bash
./scripts/generate_module.sh
```

Script akan menampilkan interactive prompts untuk:

1. **Package Type** - Pilih tipe package (features/core/shared/utilities)
2. **Package Name** - Input nama package dalam snake_case
3. **Description** - Deskripsi package (optional)
4. **Confirmation** - Konfirmasi sebelum generate

## Features

✅ **Complete Directory Structure**

- `lib/src/locale/` - Module resolver dan translation files
- `lib/src/router/` - Router dan route paths
- `lib/src/presentation/screens/` - UI screens
- `test/` - Test directory

✅ **Automatic File Generation**

- `pubspec.yaml` dengan dependencies standar
- Module resolver dengan proper imports
- Router files dengan GoRouter setup
- Translation files (en.i18n.json, id.i18n.json)
- Barrel file dengan exports
- Analysis options dan build config
- README.md

✅ **Workspace Integration**

- Auto-add package ke `pubspec.yaml` workspace section
- Auto-register router di `app_router.dart`
- Auto-run `melos bootstrap`
- Auto-run code generation

## Generated Structure

```
packages/{type}/{package_name}/
├── lib/
│   ├── {package_name}.dart              # Barrel file
│   └── src/
│       ├── locale/
│       │   ├── {package_name}_resolver.dart
│       │   └── translations/
│       │       ├── en.i18n.json
│       │       └── id.i18n.json
│       ├── router/
│       │   ├── {package_name}_router.dart
│       │   └── {package_name}_route_paths.dart
│       └── presentation/
│           └── screens/
├── test/
├── pubspec.yaml
├── analysis_options.yaml
├── build.yaml
└── README.md
```

## Example

```bash
$ ./scripts/generate_module.sh

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Select Package Type
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1) features    - Feature modules (e.g., auth_module, pond_module)
2) core        - Core infrastructure packages
3) shared      - Shared resources packages
4) utilities   - Utility packages

Enter your choice (1-4): 1
✓ Selected package type: features

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Enter Package Name
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

ℹ Package name must be in snake_case (e.g., my_module, user_management)
ℹ For feature modules, it's recommended to use '_module' suffix

Package name: notification_module
✓ Package name: notification_module
ℹ Module class: NotificationModule
ℹ Route path: /notification-module

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Enter Package Description
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Description: Notification management module
✓ Description: Notification management module

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Confirmation
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Package Type:        features
Package Name:        notification_module
Module Class:        NotificationModule
Description:         Notification management module
Location:            packages/features/notification_module

Generate this module? (y/n): y
```

## Post-Generation Steps

Setelah script selesai, lakukan:

1. **Review generated files** di `packages/{type}/{package_name}`
2. **Implement screens** di `lib/src/presentation/screens/`
3. **Update router** di `lib/src/router/{package_name}_router.dart`
4. **Add translations** di `lib/src/locale/translations/`
5. **Review app_router.dart** untuk memastikan router terdaftar dengan benar

## Regenerate Code

Jika ada perubahan pada model atau provider:

```bash
cd packages/{type}/{package_name}
flutter pub run build_runner build --delete-conflicting-outputs
```

Atau gunakan melos:

```bash
melos run generate
```

## Notes

- Package name harus snake_case (lowercase, underscore only)
- Untuk feature modules, disarankan menggunakan suffix `_module`
- Script akan otomatis menjalankan `melos bootstrap` dan code generation
- Router akan ditambahkan ke `app_router.dart` di section full-screen routes
- Translation files menggunakan Slang dengan base locale `en`

## Troubleshooting

**Error: Package already exists**

- Pastikan nama package belum digunakan
- Cek di `packages/{type}/` untuk melihat package yang sudah ada

**Error: Melos not found**

- Install melos: `dart pub global activate melos`

**Code generation fails**

- Pastikan semua dependencies sudah terinstall
- Run `melos bootstrap` manual
- Cek error message untuk detail

## Related Documentation

- [Translation Architecture Guide](../docs/architecture/TRANSLATION_ARCHITECTURE_GUIDE.md)
- [Package Template Guide](../docs/flutter_modular_migration/PACKAGE_TEMPLATE_GUIDE.md)
- [Module Router Guide](../docs/flutter_modular_migration/MODULE_ROUTER_GUIDE.md)
