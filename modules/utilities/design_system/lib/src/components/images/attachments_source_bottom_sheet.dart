import 'dart:io';

import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:design_system/src/locale/translations/strings.g.dart';
import 'package:flutter/cupertino.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:third_parties/third_parties.dart' hide Column;

class AttachmentsSourceBottomSheet extends ConsumerWidget {
  final BuildContext context;
  final double? maxHeight;
  final double? maxWidth;
  final int? imageQuality;
  final SkyCameraDevice preferredCameraDevice;
  final void Function(File) onAttachmentsSelected;
  final void Function(List<File>) onMultipleAttachmentsSelected;

  final Widget? cameraIcon;
  final Widget? galleryIcon;
  final Widget? fileIcon;
  final String? cameraLabel;
  final String? galleryLabel;
  final String? fileLabel;
  final bool withImageCompression;
  final int sizeLimit;
  final bool allowMultiple;
  final List<String>? allowedFileExtensions;
  final bool enabledFileSource;

  const AttachmentsSourceBottomSheet({
    super.key,
    required this.context,
    required this.onAttachmentsSelected,
    required this.onMultipleAttachmentsSelected,
    this.maxHeight,
    this.maxWidth,
    this.imageQuality,
    this.preferredCameraDevice = SkyCameraDevice.rear,
    this.cameraIcon,
    this.galleryIcon,
    this.fileIcon,
    this.cameraLabel,
    this.galleryLabel,
    this.fileLabel,
    this.withImageCompression = false,
    this.sizeLimit = 2000000,
    this.allowMultiple = true,
    this.allowedFileExtensions,
    this.enabledFileSource = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(designSystemModuleResolverProvider);

    return SafeArea(
      minimum: const EdgeInsets.all(24),
      child: Column(
        spacing: 12,
        children: [
          _buildOptionButton(
            context: context,
            icon: cameraIcon,
            iconData: Icons.camera_alt_rounded,
            label: cameraLabel ?? locale.translations.media.camera,
            onTap: () {
              context.pop();
              _onPickImage(this.context, locale, ImageSource.camera);
            },
          ),
          _buildOptionButton(
            context: context,
            icon: galleryIcon,
            iconData: Icons.photo_library,
            label: galleryLabel ?? locale.translations.media.gallery,
            onTap: () {
              context.pop();
              _onPickImage(this.context, locale, ImageSource.gallery);
            },
          ),
          if (enabledFileSource)
            _buildOptionButton(
              context: context,
              icon: fileIcon,
              iconData: CupertinoIcons.doc_text_fill,
              label: fileLabel ?? locale.translations.media.document,
              onTap: () {
                context.pop();
                _onPickFile(this.context);
              },
            ),
        ],
      ),
    );
  }

  Widget _buildOptionButton({
    required BuildContext context,
    required IconData iconData,
    required String label,
    required Function() onTap,
    Widget? icon,
  }) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: colors.neutral20,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: colors.gray10),
        ),
        child: Row(
          children: [
            icon ?? Icon(iconData, color: colors.textColor60, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: typography.bodyMediumRegular.copyWith(
                  color: colors.textColor90,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: colors.textColor40, size: 16),
          ],
        ),
      ),
    );
  }

  Future<void> _onPickImage(
    BuildContext context,
    AppLocale locale,
    ImageSource source,
  ) async {
    if (source == ImageSource.camera) {
      final permission = await Permission.camera.request();
      if (context.mounted) {
        if (permission.isPermanentlyDenied) {
          permissionOpenSettings(
            context,
            locale.translations,
            locale.translations.permission.camera,
          );
        } else if (permission.isGranted) {
          _pickSingleImage(context, SkyImageSource.camera);
        }
      }
    } else {
      bool isGranted = await _checkPermission(context, locale);
      if (context.mounted && isGranted) {
        if (allowMultiple) {
          _pickMultipleImage(context, SkyImageSource.gallery);
        } else {
          _pickSingleImage(context, SkyImageSource.gallery);
        }
      }
    }
  }

  Future<bool> _checkPermission(BuildContext context, AppLocale locale) async {
    final PermissionStatus permission;
    if (Platform.isIOS) {
      final before = await Permission.photos.status;
      debugPrint('Before request: $before');
      permission = await Permission.photos.request();
      debugPrint('After request: $permission');
      if (permission.isGranted || permission.isLimited) {
        return true;
      }

      if (permission.isPermanentlyDenied) {
        if (context.mounted) {
          permissionOpenSettings(
            context,
            locale.translations,
            locale.translations.permission.galleryPhoto,
          );
        }
      }

      return false;
    } else {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      if (androidInfo.version.sdkInt < 33) {
        permission = await Permission.storage.request();
        if (context.mounted) {
          if (permission.isPermanentlyDenied) {
            permissionOpenSettings(
              context,
              locale.translations,
              locale.translations.permission.galleryPhoto,
            );
          } else if (permission.isDenied) {
            permissionError(context, locale.translations);
          }
        }

        return permission.isGranted;
      } else {
        Map<Permission, PermissionStatus> permissionList = await [
          Permission.photos,
          Permission.videos,
        ].request();

        bool isGranted = permissionList.values.every((e) => e.isGranted);
        if (context.mounted) {
          if (permissionList.values.contains(
            PermissionStatus.permanentlyDenied,
          )) {
            permissionOpenSettings(
              context,
              locale.translations,
              locale.translations.permission.storage,
            );
          } else if (!isGranted) {
            permissionError(context, locale.translations);
          }
        }
        return isGranted;
      }
    }
  }

  Future<void> _pickSingleImage(
    BuildContext context,
    SkyImageSource source,
  ) async {
    final pickedFile = await ImagePickerHelper.pickImage(
      source: source,
      maxHeight: withImageCompression ? 1024 : maxHeight,
      maxWidth: withImageCompression ? 1024 : maxWidth,
      imageQuality: imageQuality,
      preferredCameraDevice: preferredCameraDevice,
    );
    if (pickedFile != null) {
      File imageFile = File(pickedFile.path);
      if (withImageCompression) {
        imageFile = await ImageCompressionHelper.compressImageWithLimit(
          file: imageFile,
          limit: sizeLimit,
        );
      }
      onAttachmentsSelected(imageFile);
    }
  }

  Future<void> _pickMultipleImage(
    BuildContext context,
    SkyImageSource source,
  ) async {
    final List<File> result = await ImagePickerHelper.pickImages(
      source: source,
      maxHeight: withImageCompression ? 1024 : maxHeight,
      maxWidth: withImageCompression ? 1024 : maxWidth,
      imageQuality: imageQuality,
    );
    onMultipleAttachmentsSelected(result.map((e) => File(e.path)).toList());
  }

  Future<void> _onPickFile(BuildContext context) async {
    List<File> result =
        await FilePickerHelper.pickFile(
          context,
          allowMultiple: allowMultiple,
          allowedExtensions:
              allowedFileExtensions ?? MediaHelper.fileExtensions,
        ) ??
        [];
    onMultipleAttachmentsSelected(result);
  }

  void permissionOpenSettings(
    BuildContext context,
    Translations translation,
    String message,
  ) {
    DialogHelper.warning(
      context: context,
      title: translation.permission.warning,
      message: message,
      confirmText: translation.permission.openSetting,
      cancelText: translation.button.back,
      onConfirm: openAppSettings,
      onCancel: () {
        context.pop();
      },
    );
  }

  void permissionError(BuildContext context, Translations translation) {
    DialogHelper.warning(
      context: context,
      title: translation.permission.warning,
      message: translation.permission.storage,
      confirmText: translation.button.back,
      onConfirm: () {
        context.pop();
      },
    );
  }
}
