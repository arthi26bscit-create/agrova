import 'package:agrova_farming_traditions/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Agrova navigation menu renders all 5 sections', (tester) async {
    await tester.pumpWidget(const AgrovaApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Agrova'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Traditions'), findsWidgets);
    expect(find.text('Culture'), findsWidgets);
    expect(find.text('Quiz'), findsWidgets);
    expect(find.text('About'), findsWidgets);

    await tester.tap(find.text('About').last);
    await tester.pumpAndSettle();
    expect(find.text('About Agrova'), findsOneWidget);
  });
}
