import 'package:flutter_test/flutter_test.dart';
import 'package:lab07_destini/story_brain.dart';
import 'package:lab07_destini/main.dart';

void main() {
  test('All paths reach the intended ending and can restart', () {
    for (final path in [
      [1, 1],
      [1, 2],
      [2, 2],
      [2, 1, 1],
      [2, 1, 2],
    ]) {
      final brain = StoryBrain();
      for (final choice in path) {
        brain.nextStory(choice);
      }
      expect(brain.current.isEnding, true);
      brain.nextStory(1);
      expect(brain.index, 0);
      expect(brain.current.isEnding, false);
    }
  });
  testWidgets('Ending hides choice two and restart returns to the beginning', (
    tester,
  ) async {
    await tester.pumpWidget(const DestiniApp());
    await tester.tap(find.text('Cảm ơn và ở lại chờ cứu hộ'));
    await tester.pump();
    await tester.tap(find.text('Đi bộ đến căn nhà có ánh đèn'));
    await tester.pump();
    expect(find.text('Bắt đầu lại'), findsOneWidget);
    expect(find.text('Đồng ý đi đường tắt'), findsNothing);
    await tester.tap(find.text('Bắt đầu lại'));
    await tester.pump();
    expect(find.text('Cảm ơn và ở lại chờ cứu hộ'), findsOneWidget);
  });
}
