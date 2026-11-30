import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vibic_flutter_preview/main.dart';

void main() {
  Future<void> openPreview(WidgetTester tester, {double width = 390}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(width, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const VibicApp());
    await tester.pumpAndSettle();
  }

  testWidgets('search works within the selected chat filter', (tester) async {
    await openPreview(tester, width: 320);
    expect(find.text('Анна Петрова'), findsOneWidget);
    expect(find.text('Команда студии'), findsOneWidget);

    await tester.tap(find.text('Сообщества'));
    await tester.pumpAndSettle();
    expect(find.text('Анна Петрова'), findsNothing);
    expect(find.text('Команда студии'), findsOneWidget);

    final search = find.byType(TextField);
    await tester.enterText(search, '  ПЛАНЫ  ');
    await tester.pumpAndSettle();
    expect(find.text('Планы на выходные'), findsOneWidget);
    expect(find.text('Команда студии'), findsNothing);

    await tester.tap(find.text('Личные'));
    await tester.pumpAndSettle();
    expect(find.text('Чаты не найдены'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('opening a chat and sending text updates the preview', (
    tester,
  ) async {
    await openPreview(tester);
    await tester.tap(find.text('Анна Петрова'));
    await tester.pumpAndSettle();
    expect(find.text('в сети'), findsOneWidget);
    expect(find.text('Встретимся у входа в семь?'), findsOneWidget);
    expect(find.byTooltip('Отправить'), findsNothing);

    await tester.enterText(find.byType(TextField), '  До встречи!  ');
    await tester.pump();
    await tester.tap(find.byTooltip('Отправить'));
    await tester.pumpAndSettle();
    expect(find.text('До встречи!'), findsOneWidget);

    await tester.tap(find.byTooltip('Назад'));
    await tester.pumpAndSettle();
    expect(find.text('До встречи!'), findsOneWidget);

    await tester.tap(find.text('Анна Петрова'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('До встречи!'),
      160,
      scrollable: find.descendant(
        of: find.byType(ListView),
        matching: find.byType(Scrollable),
      ),
    );
    expect(find.text('До встречи!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
