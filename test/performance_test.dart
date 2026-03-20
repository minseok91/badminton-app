import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:badminton_app/main_screen.dart';

void main() {
  testWidgets('Performance test for MainScreen BottomNavigationBar', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: MainScreen()));

    final stopwatch = Stopwatch()..start();

    for (int i = 0; i < 1000; i++) {
      await tester.tap(find.byIcon(Icons.category));
      await tester.pump();
      await tester.tap(find.byIcon(Icons.home));
      await tester.pump();
    }

    stopwatch.stop();
    print('Time elapsed for 1000 iterations (2000 taps/pumps): ${stopwatch.elapsedMilliseconds} ms');
  });
}
