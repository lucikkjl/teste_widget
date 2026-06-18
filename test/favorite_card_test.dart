import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:teste_widget/favorite_card.dart'; 

void main() {
  testWidgets('Renderizar o card e favoritar ao clicar', (WidgetTester tester) async {
    
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FavoriteCard(title: 'Apresentação de Flutter'),
        ),
      ),
    );

    expect(find.text('Apresentação de Flutter'), findsOneWidget);
    
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);

    await tester.tap(find.byType(IconButton));

    //await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsNothing);
  });
}