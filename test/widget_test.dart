import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app/main.dart';

void main() {
  testWidgets('Notes app loads home page', (WidgetTester tester) async {
    await tester.pumpWidget(const NotesApp());
    await tester.pump();
    expect(find.text('My Notes'), findsOneWidget);
  });

  testWidgets('Notes app can toggle between Grid View and List View', (WidgetTester tester) async {
    await tester.pumpWidget(const NotesApp());
    await tester.pump();

    // Verify grid view icon is present initially (toggle button shows list icon to switch to list view)
    expect(find.byIcon(Icons.view_list_rounded), findsOneWidget);

    // Tap to switch to List View
    await tester.tap(find.byIcon(Icons.view_list_rounded));
    await tester.pump(const Duration(milliseconds: 500));

    // Now toggle button should show grid icon to switch back
    expect(find.byIcon(Icons.grid_view_rounded), findsOneWidget);

    // Switch back to Grid View
    await tester.tap(find.byIcon(Icons.grid_view_rounded));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byIcon(Icons.view_list_rounded), findsOneWidget);
  });
}
