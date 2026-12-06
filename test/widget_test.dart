import 'package:flutter_test/flutter_test.dart';
import 'package:caregiver_app/main.dart';

void main() {
  testWidgets('Caregiver app launches successfully',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CaregiverApp());

    expect(find.text('Welcome Back!'), findsOneWidget);
  });
}
