import 'package:flutter_test/flutter_test.dart';
import 'package:klinikkartini_mobile/main.dart';

void main() {
  testWidgets('App should launch', (WidgetTester tester) async {
    await tester.pumpWidget(const KlinikKartiniApp());
    expect(find.text('Klinik Kartini'), findsOneWidget);
  });
}
