// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:cw3/main.dart';
import 'package:cw3/theme_provider.dart';

void main() {
  testWidgets('Task app loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => ThemeProvider(),
        child: const TaskManagerApp(),
      ),
    );

    // Verify that our task app shows the correct initial state.
    expect(find.text('My Daily Tasks'), findsOneWidget);
    expect(find.text('What do you need to do?'), findsOneWidget);
    expect(find.text('Add Task'), findsOneWidget);
    expect(find.text('🎯 No tasks yet!\nAdd your first task above to get started.'), findsOneWidget);
  });
}
