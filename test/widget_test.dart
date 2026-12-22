import 'package:flutter_test/flutter_test.dart';
import 'package:coffee_shop_palembang/main.dart';

void main() {
  testWidgets('App renders LoginScreen and navigates to HomeScreen', (WidgetTester tester) async {
    await tester.pumpWidget(const CoffeeShopPalembangApp());
    expect(find.text('Coffee Shop Palembang'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);

    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    expect(find.text('Halo, Ewaldo'), findsOneWidget);
  });
}
