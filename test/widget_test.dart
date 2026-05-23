import 'package:flutter_test/flutter_test.dart';

import 'package:sindhanur_mart/main.dart';

void main() {
  testWidgets('Calculator app renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    expect(find.text('Calculator'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    expect(find.text('C'), findsOneWidget);
    expect(find.text('='), findsOneWidget);
  });

  testWidgets('Calculator performs addition', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.text('5'));
    await tester.pump();
    await tester.tap(find.text('+'));
    await tester.pump();
    await tester.tap(find.text('3'));
    await tester.pump();
    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('8'), findsOneWidget);
  });

  testWidgets('Calculator clears input', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.text('5'));
    await tester.pump();

    expect(find.text('5'), findsWidgets);

    await tester.tap(find.text('C'));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
  });
}
