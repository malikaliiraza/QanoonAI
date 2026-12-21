import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qanoon_ai/main.dart';
import 'package:qanoon_ai/services/saved_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final repo = SavedRepository(await SharedPreferences.getInstance());
    await tester.pumpWidget(QanoonApp(repository: repo));
    await tester.pumpAndSettle();
  }

  testWidgets('app loads with name, version and disclaimer visible', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(find.text('QanoonAI'), findsOneWidget);
    expect(find.text('v0.2.0'), findsOneWidget);
    expect(find.textContaining('not legal advice'), findsOneWidget);
    expect(find.textContaining('no AI model'), findsOneWidget);
  });

  testWidgets('language toggle switches to Urdu RTL and back', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('اردو'));
    await tester.pumpAndSettle();
    expect(find.text('پوچھیں'), findsWidgets);
    final directionality = tester.widget<Directionality>(
      find
          .ancestor(
            of: find.text('پوچھیں').first,
            matching: find.byType(Directionality),
          )
          .first,
    );
    expect(directionality.textDirection, TextDirection.rtl);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Find guidance'), findsOneWidget);
  });

  testWidgets('asking a question shows the matching guide', (tester) async {
    await pumpApp(tester);
    await tester.enterText(
      find.byType(TextField).first,
      'my cheque bounced what do I do',
    );
    await tester.tap(find.text('Find guidance'));
    await tester.pumpAndSettle();
    expect(find.text('Best matching guide'), findsOneWidget);
    expect(find.textContaining('Cheque dishonour'), findsOneWidget);
  });

  testWidgets('unmatched question shows honest no-match state', (tester) async {
    await pumpApp(tester);
    await tester.enterText(
      find.byType(TextField).first,
      'how to cook biryani at home',
    );
    await tester.tap(find.text('Find guidance'));
    await tester.pumpAndSettle();
    expect(find.text('No guide matched'), findsOneWidget);
    expect(find.textContaining('no answer has been made up'), findsOneWidget);
  });

  testWidgets('guides tab lists guides and search filters them', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('Guides'));
    await tester.pumpAndSettle();
    expect(find.textContaining('FIR and police complaint'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'challan');
    await tester.pumpAndSettle();
    expect(find.textContaining('Traffic challan'), findsOneWidget);
    expect(find.textContaining('FIR and police complaint'), findsNothing);
  });

  testWidgets('document tab sample analysis shows findings, CNIC masked', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 4200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await pumpApp(tester);
    await tester.tap(find.text('Document'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Try a sample document'));
    await tester.pumpAndSettle();
    expect(find.text('Dates found'), findsOneWidget);
    expect(find.textContaining('masked, never displayed'), findsOneWidget);
    // The full CNIC from the sample must not appear in any findings text
    // (it only remains in the user's own input field).
    expect(
      find.byWidgetPredicate(
        (w) => w is Text && (w.data ?? '').contains('35202-1234567-1'),
      ),
      findsNothing,
    );
  });

  testWidgets('guides tab search finds the v0.2.0 guides', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Guides'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'inheritance');
    await tester.pumpAndSettle();
    expect(find.textContaining('Inheritance basics'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'electricity bill');
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Electricity or gas bill dispute'),
      findsOneWidget,
    );
  });
}
