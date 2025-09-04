import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:book_haven_app/main.dart';

void main() {
  Future<void> login(WidgetTester tester) async {
    await tester.pumpWidget(const BookStoreApp());
    await tester.enterText(find.byType(TextFormField).first, 'test@test.com');
    await tester.enterText(find.byType(TextFormField).last, 'password');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pumpAndSettle();
  }

  testWidgets('Successful Sign In navigates to HomeScreen', (WidgetTester tester) async {
    await login(tester);

    expect(find.text('Explore Our Collection'), findsOneWidget);
    expect(find.text('Book of the Day'), findsOneWidget);
    expect(find.text('Unlock a World of Stories'), findsNothing);
  });

  testWidgets('Failed Sign In shows a SnackBar with error', (WidgetTester tester) async {
    await tester.pumpWidget(const BookStoreApp());

    await tester.enterText(find.byType(TextFormField).first, 'wrong@test.com');
    await tester.enterText(find.byType(TextFormField).last, 'wrongpassword');

    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pump();

    expect(find.text('Invalid email or password.'), findsOneWidget);
    expect(find.text('Explore Our Collection'), findsNothing);
  });

  testWidgets('Search filters the book list correctly', (WidgetTester tester) async {
    await login(tester);

    expect(find.text('The Great Gatsby'), findsOneWidget);
    expect(find.text('The Alchemist'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Gatsby');
    await tester.pumpAndSettle();

    expect(find.text('The Great Gatsby'), findsOneWidget);
    expect(find.text('The Alchemist'), findsNothing);

    await tester.tap(find.byIcon(Icons.clear));
    await tester.pumpAndSettle();

    expect(find.text('The Great Gatsby'), findsOneWidget);
    expect(find.text('The Alchemist'), findsOneWidget);
  });

  testWidgets('Navigates to Bookshelf screen and shows correct data', (WidgetTester tester) async {
    await login(tester);

    await tester.tap(find.byIcon(Icons.bookmark_border_outlined));
    await tester.pumpAndSettle();

    expect(find.text('My Bookshelf'), findsOneWidget);
    expect(find.text('To Read (1)'), findsOneWidget);
    expect(find.text('Finished (1)'), findsOneWidget);
    expect(find.text('2025 Reading Challenge'), findsOneWidget);
  });

  testWidgets('Adding item to cart shows badge on cart icon', (WidgetTester tester) async {
    await login(tester);

    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add_shopping_cart).first);
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });
}