import 'package:flutter_test/flutter_test.dart';
import 'package:vocadexa/app/app.dart';

void main() {
  testWidgets('application shell starts', (tester) async {
    await tester.pumpWidget(const VocaDexaApp());
    expect(find.text('VocaDexa'), findsOneWidget);
  });
}
