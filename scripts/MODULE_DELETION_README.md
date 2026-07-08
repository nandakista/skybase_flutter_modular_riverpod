# Module Deletion Script

## Overview

Shell script untuk menghapus module/package dari Flutter modular monorepo QCSHARP Mobile dengan cleanup otomatis.

## Usage

```bash
./scripts/delete_module.sh
```

Script akan menampilkan interactive prompts untuk:

1. **Package Type** - Pilih tipe package (features/core/shared/utilities)
2. **Package Selection** - Pilih module yang ingin dihapus dari list
3. **Confirmation** - Konfirmasi dengan mengetik 'DELETE' (uppercase)

## Features

✅ **Safe Deletion with Confirmation**

- Interactive package selection
- Requires typing 'DELETE' to confirm
- Shows what will be deleted before proceeding

✅ **Complete Cleanup**

- Delete module directory dan semua files
- Remove dari `pubspec.yaml` workspace section
- Remove import dari `app_router.dart`
- Remove router registration dari `app_router.dart`
- Auto-run `melos bootstrap` untuk update workspace

✅ **User-Friendly**

- Colored output untuk better UX
- Clear success/error messages
- List available packages untuk dipilih

## Example

```bash
$ ./scripts/delete_module.sh

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Select Package Type
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1) features    - Feature modules
2) core        - Core infrastructure packages
3) shared      - Shared resources packages
4) utilities   - Utility packages

Enter your choice (1-4): 1
✓ Selected package type: features

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Available Packages in features
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1) auth_module
2) home_module
3) parameter_module
4) pond_module
5) profile_module

Enter package number to delete (or 'q' to quit): 3
✓ Selected package: parameter_module

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  ⚠️  DANGER ZONE ⚠️
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

⚠ You are about to DELETE the following module:

Package Type:        features
Package Name:        parameter_module
Location:            packages/features/parameter_module

✗ This action CANNOT be undone!

ℹ The following will be removed:
ℹ   • Module directory and all files
ℹ   • Entry from workspace configuration
ℹ   • Router registration from app_router.dart

Type 'DELETE' (in uppercase) to confirm: DELETE
```

## What Gets Deleted

1. **Module Directory**
   - Entire `packages/{type}/{package_name}/` folder
   - All source files, tests, and configurations

2. **Workspace Configuration**
   - Entry removed from `pubspec.yaml` workspace section

3. **App Router**
   - Import statement removed
   - Router registration removed

4. **Workspace Update**
   - `melos bootstrap` runs automatically

## Safety Features

- ⚠️ Requires exact 'DELETE' confirmation
- 📋 Shows complete list of what will be deleted
- 🔍 Validates package exists before deletion
- 🛡️ Cannot be undone - use with caution!

## Notes

- Script akan exit jika package tidak ditemukan
- Jika melos tidak terinstall, akan skip bootstrap step
- Backup files (.bak) otomatis dihapus setelah cleanup

## Related Scripts

- [`generate_module.sh`](./generate_module.sh) - Generate new module
- [`MODULE_GENERATOR_README.md`](./MODULE_GENERATOR_README.md) - Generator documentation
