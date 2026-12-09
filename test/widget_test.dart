import 'package:ai_cesar_garcia_fakestore/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  testWidgets('muestra el nombre del proyecto', (tester) async {
    final cliente = MockClient((_) async => http.Response('[]', 200));
    await tester.pumpWidget(CatalogoApp(cliente: cliente));
    expect(find.text('Catálogo de tienda'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('No hay productos disponibles.'), findsOneWidget);
    cliente.close();
  });
}
