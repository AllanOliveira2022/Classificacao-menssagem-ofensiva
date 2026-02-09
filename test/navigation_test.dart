import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clasificaxao/splash.dart';
import 'package:clasificaxao/home.dart';
import 'package:clasificaxao/classify_screen.dart';

void main() {
  testWidgets('Splash navigates to Home after 8s and Home -> Classify', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: const SplashScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
        '/classify': (context) => const ClassifyScreen(),
      },
    ));

    // Inicialmente estamos na Splash
    expect(find.byType(SplashScreen), findsOneWidget);

    // Avançar o tempo 8 segundos para disparar o Future.delayed
    await tester.pump(const Duration(seconds: 8));
    await tester.pumpAndSettle();

    // Agora devemos estar na Home
    expect(find.byType(HomeScreen), findsOneWidget);

    // Encontrar o botão Começar agora e tocar
    final startButton = find.text('Começar agora');
    expect(startButton, findsOneWidget);
    await tester.tap(startButton);
    await tester.pumpAndSettle();

    // Deve navegar para a tela Classify
    expect(find.byType(ClassifyScreen), findsOneWidget);
  });
}
