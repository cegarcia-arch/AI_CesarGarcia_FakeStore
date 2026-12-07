import 'package:ai_cesar_garcia_fakestore/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('muestra el nombre del proyecto', (tester) async {
    await tester.pumpWidget(const CatalogoApp());
    expect(find.text('Catálogo de tienda'), findsOneWidget);
  });
}
