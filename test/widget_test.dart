import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_feed_app/main.dart';
import 'package:cloud_feed_app/injection_container.dart' as di;

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await di.init();
  });

  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const CloudFeedApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
