import 'package:flutter_test/flutter_test.dart';

import 'package:bucket_list/main.dart';

void main() {
  testWidgets('Home screen displays title and activities', (WidgetTester tester) async {
    await tester.pumpWidget(const BucketListApp());
    await tester.pumpAndSettle();

    expect(find.text('My Bucket List'), findsOneWidget);
    expect(find.text('Voyage au Japon'), findsOneWidget);

    await tester.tap(find.text('Aventure').first);
    await tester.pumpAndSettle();

    expect(find.text('Voyage au Japon'), findsNothing);
    expect(find.text('Road trip en Islande'), findsOneWidget);
  });

  testWidgets('Tapping an activity opens detail screen', (WidgetTester tester) async {
    await tester.pumpWidget(const BucketListApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Voyage au Japon'));
    await tester.pumpAndSettle();

    expect(find.text('Ajouter à ma Bucket List'), findsOneWidget);
    expect(find.text('Description'), findsOneWidget);
  });
}
