import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_lab10/main.dart';

void main() {
  testWidgets('shows the streaming home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const NetStreamApp());

    expect(find.text('NETSTREAM'), findsOneWidget);
    expect(find.text('Tendencias ahora'), findsOneWidget);
  });
}
