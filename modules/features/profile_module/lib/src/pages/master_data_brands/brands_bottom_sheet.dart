import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:profile_module/profile_module.dart';
import 'package:profile_module/src/pages/master_data_brands/brands_notifier.dart';
import 'package:third_parties/riverpod.dart';

class BrandsBottomSheet extends ConsumerWidget {
  const BrandsBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(profileModuleResolverProvider);
    final units = ref.watch(brandsProvider);
    final notifier = ref.read(brandsProvider.notifier);

    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const HeaderBottomSheet(title: 'Pilih Unit'),
          Flexible(
            child: units.whenWithEmpty(
              data: (data) => ListView.separated(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const ClampingScrollPhysics(),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final item = data[index];
                  return ListTile(
                    title: Text(item.name),
                    dense: true,
                    trailing: Wrap(
                      spacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Icon(
                          Icons.keyboard_arrow_right,
                          size: 16,
                          color: context.appColors.gray70,
                        ),
                      ],
                    ),
                    onTap: () async {
                      final result = await SkyConfirmationDialog.show(
                        context: context,
                        title: locale.translations.selectUnit.confirmationTitle,
                        message:
                            locale.translations.selectUnit.confirmationSubtitle,
                      );
                      if (result == true && context.mounted) {
                        Navigator.of(context).pop(item);
                      }
                    },
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return const Divider();
                },
              ),
              loading: () => const PlatformLoadingIndicator(),
              empty: () => const EmptyView(),
              error: (error, stackTrace) => ErrorView(
                errorSubtitle: error.toString(),
                onRetry: () {
                  notifier.refresh();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
