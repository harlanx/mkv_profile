import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'page_notifier.g.dart';

@Riverpod(keepAlive: true)
class CurrentPage extends _$CurrentPage {
  @override
  int build() => 0;

  void update(int index) => state = index;
}
