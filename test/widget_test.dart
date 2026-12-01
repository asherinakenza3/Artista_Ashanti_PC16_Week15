import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week15_navigation_forms/main.dart';

void main() {
  testWidgets('Registration form is displayed', (tester) async {
    await tester.pumpWidget(const Week15App());

    expect(find.text('Registration Form'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);
  });

  testWidgets('Empty fields show validation errors', (tester) async {
    await tester.pumpWidget(const Week15App());

    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your full name.'), findsOneWidget);
    expect(find.text('Please enter your email address.'), findsOneWidget);
    expect(find.text('Confirmation'), findsNothing);
  });

  testWidgets('Invalid email prevents navigation', (tester) async {
    await tester.pumpWidget(const Week15App());

    await tester.enterText(find.byType(TextFormField).at(0), 'Ashanti Artista');
    await tester.enterText(find.byType(TextFormField).at(1), 'invalid-email');

    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter a valid email address.'), findsOneWidget);
    expect(find.text('Confirmation'), findsNothing);
  });

  testWidgets('Valid submission opens confirmation and back returns', (
    tester,
  ) async {
    await tester.pumpWidget(const Week15App());

    await tester.enterText(find.byType(TextFormField).at(0), 'Ashanti Artista');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'ashanti@gmail.com',
    );

    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Registration Successful!'), findsOneWidget);
    expect(find.text('Ashanti Artista'), findsOneWidget);
    expect(find.text('ashanti@gmail.com'), findsOneWidget);

    final backButton = find.text('Back to Registration Form');

    await tester.ensureVisible(backButton);
    await tester.tap(backButton);
    await tester.pumpAndSettle();

    expect(find.text('Registration Form'), findsOneWidget);
  });
}
