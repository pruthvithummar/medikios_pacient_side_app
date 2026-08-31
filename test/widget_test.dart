import 'package:flutter_test/flutter_test.dart';
import 'package:medikios_pacient_side_app/main.dart';

void main() {
  testWidgets('MediKiosk smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MediKioskApp());

    // Verify that we are on the Language Selection screen.
    expect(find.text('Select your language'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
  });
}
