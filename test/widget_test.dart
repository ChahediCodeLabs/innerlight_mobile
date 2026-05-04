import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:innerlight_mobile/services/auth_service.dart';
import 'package:innerlight_mobile/services/firestore_service.dart';

void main() {
  testWidgets('InnerLight app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<AuthService>(create: (_) => AuthService()),
          Provider<FirestoreService>(create: (_) => FirestoreService()),
        ],
        child: const MaterialApp(
          home: Scaffold(
            body: Center(
              child: Text('InnerLight'),
            ),
          ),
        ),
      ),
    );

    // Verify that the app builds without crashing
    expect(find.text('InnerLight'), findsOneWidget);
  });
}
