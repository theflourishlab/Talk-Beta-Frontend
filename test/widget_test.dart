// import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:talkbeta/main.dart';

void main() {
  testWidgets('App starts', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TalkBetaApp());

    // Verify that the home screen title is present.
    expect(find.text('Daily Fluency\nPractice'), findsOneWidget);
  });
}
