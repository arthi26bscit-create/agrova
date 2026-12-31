import 'package:agrova_farming_traditions/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Agrova app renders Home screen and bottom navigation', (tester) async {
    await tester.pumpWidget(const AgrovaApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Agrova'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Culture'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
  });
}
