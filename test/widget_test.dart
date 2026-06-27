import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app/main.dart';

void main() {
  testWidgets('Notes app loads home page', (WidgetTester tester) async {
    await tester.pumpWidget(const NotesApp());
    await tester.pump();
    expect(find.text('My Notes'), findsOneWidget);
  });
}
