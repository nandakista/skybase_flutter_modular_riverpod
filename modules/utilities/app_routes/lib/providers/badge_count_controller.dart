import 'package:third_parties/third_parties.dart';

part 'badge_count_controller.g.dart';

@Riverpod(keepAlive: true)
int badgeCount(Ref ref) {
  // final feed = ref.watch(savedFeedDataProvider);
  // final temp = ref.watch(savedTempDataProvider);

  const feedLength =  2;
  const tempLength = 2;

  return feedLength + tempLength;
}