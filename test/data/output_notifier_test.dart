import 'package:flutter_test/flutter_test.dart';
import 'package:mkv_profile/data/output_notifier.dart';
import 'package:mkv_profile/models/models.dart';

void main() {
  test('outputs with the same timestamp receive distinct row IDs', () {
    final notifier = OutputNotifier();
    final timestamp = DateTime(2026, 1, 1);
    final info = OutputInfo(
      taskStatus: TaskStatus.completed,
      outputPath: r'C:\Media\Output',
      log: 'done',
    );
    OutputBasic makeOutput(String title) => OutputBasic(
      title: title,
      path: r'C:\Media\Output',
      profile: 'Test',
      info: info,
      dateTime: timestamp,
      duration: Duration.zero,
    );

    notifier.add([makeOutput('First'), makeOutput('Second')]);

    expect(notifier.items, hasLength(2));
    expect(notifier.items.values.map((item) => item.title), [
      'First',
      'Second',
    ]);
  });

  test('removing outputs also clears their selected IDs', () {
    final notifier = OutputNotifier();
    notifier.add([
      OutputBasic(
        title: 'Example',
        path: r'C:\Media\Output',
        profile: 'Test',
        info: const OutputInfo(
          taskStatus: TaskStatus.completed,
          outputPath: r'C:\Media\Output',
          log: 'done',
        ),
        dateTime: DateTime(2026, 1, 1),
        duration: Duration.zero,
      ),
    ]);
    notifier.addSelected({0});

    notifier.remove({0});

    expect(notifier.items, isEmpty);
    expect(notifier.selected, isEmpty);
  });
}
