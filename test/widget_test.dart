
import 'package:flutter_test/flutter_test.dart';
import 'package:dragon_ball_exploraapi/main.dart';

void main() {
  testWidgets('Exibe corretamente a tela de abertura',
          (WidgetTester tester) async {
        // Inicializa o aplicativo
        await tester.pumpWidget(const DragonBallApp());
        await tester.pumpAndSettle();

        // Verifica os elementos da Splash Screen
        expect(find.text('EXPLORE O UNIVERSO'), findsOneWidget);
        expect(find.text('EXPLORAR AGORA'), findsOneWidget);
        expect(find.text('DRAGON BALL EXPLORAAPI'), findsOneWidget);
      });

  testWidgets('Navega para a tela inicial ao clicar no botão',
          (WidgetTester tester) async {
        // Inicializa o aplicativo
        await tester.pumpWidget(const DragonBallApp());
        await tester.pumpAndSettle();

        // Clica no botão de exploração
        await tester.tap(find.text('EXPLORAR AGORA'));
        await tester.pumpAndSettle();

        // Verifica se a navegação aconteceu
        expect(
          find.text('Seu universo está sendo preparado!'),
          findsOneWidget,
        );
      });
}
