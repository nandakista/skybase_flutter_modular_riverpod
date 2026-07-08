import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:home_module/src/locale/home_module_resolver.dart';
import 'package:home_module/src/pages/home_notifier.dart';
import 'package:resources/gen/assets.gen.dart';
import 'package:third_parties/riverpod.dart';
import 'package:third_parties/ui.dart';

class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(homeModuleResolverProvider);
    final paginationState = ref.watch(brandTypesProvider);
    final notifier = ref.read(brandTypesProvider.notifier);
    final searchController = useTextEditingController();

    useEffect(() {
      Future.microtask(() => notifier.load());
      // Remove native splash screen after first frame is rendered
      WidgetsBinding.instance.addPostFrameCallback((_) {
        FlutterNativeSplash.remove();
      });
      return null;
    }, []);

    return KeyboardDismisser(
      child: Scaffold(
        appBar: AppBar(title: Text(locale.translations.title)),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: 'Search username...',
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12),
                    child: SkyFormField.prefixSvg(
                      Assets.icons.general.search.path,
                      color: Colors.black,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                onChanged: (value) async {
                  Debouncer.run(
                    callback: () async {
                      notifier.setFilter(value.orNull);
                      await notifier.refresh();
                    },
                  );
                },
                onSubmitted: (value) async {
                  notifier.setFilter(value.orNull);
                  await notifier.refresh();
                },
              ),
            ),
            Expanded(
              child: PaginationListView(
                state: paginationState.paginationState,
                onLoadMore: notifier.loadMore,
                onRefresh: notifier.refresh,
                onRetry: notifier.load,
                allLoaded: paginationState.allLoaded,
                itemCount: paginationState.items.length,
                itemBuilder: (context, index) {
                  final user = paginationState.items[index];
                  return ListTile(
                    title: Text(
                      user.name,
                      style: context.appTypography.bodyMediumSemibold,
                    ),
                    subtitle: Text(
                      'Brand ID: ${user.brandId}',
                      style: context.appTypography.labelLargeRegular,
                    ),
                    leading: BoxWidget(
                      width: 48,
                      height: 48,
                      radius: 12,
                      child: Center(
                        child: Icon(
                          Icons.phone_iphone,
                          color: context.appColors.primary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
