import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:badminton_app/main_screen.dart';

void main() {
  testWidgets('BottomNavigationBar interaction updates selected index', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: MainScreen()));

    // Verify initial state
    final bottomNavBar = tester.widget<BottomNavigationBar>(find.byType(BottomNavigationBar));
    expect(bottomNavBar.currentIndex, 0);

    // Tap on the second item ('카테고리')
    await tester.tap(find.text('카테고리'));
    await tester.pumpAndSettle();

    // Verify index updated
    final updatedBottomNavBar = tester.widget<BottomNavigationBar>(find.byType(BottomNavigationBar));
    expect(updatedBottomNavBar.currentIndex, 1);

    // Tap on the third item ('내모임')
    await tester.tap(find.text('내모임'));
    await tester.pumpAndSettle();

    // Verify index updated
    final thirdBottomNavBar = tester.widget<BottomNavigationBar>(find.byType(BottomNavigationBar));
    expect(thirdBottomNavBar.currentIndex, 2);

    // Tap on the fourth item ('프로필')
    await tester.tap(find.text('프로필'));
    await tester.pumpAndSettle();

    // Verify index updated
    final finalBottomNavBar = tester.widget<BottomNavigationBar>(find.byType(BottomNavigationBar));
    expect(finalBottomNavBar.currentIndex, 3);
  });
}
