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
    expect(find.text('v0.6.0'), findsOneWidget);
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
    await tester.scrollUntilVisible(
      find.text('Best matching guide'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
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
    await tester.scrollUntilVisible(
      find.text('No guide matched'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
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

  testWidgets('province selection shows in guide and is remembered', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 4200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await pumpApp(tester);
    expect(find.text('Your province or region'), findsOneWidget);
    expect(find.text('Not selected yet'), findsOneWidget);

    await tester.tap(find.text('Punjab'));
    await tester.pumpAndSettle();
    // Header of the selector now shows the chosen province as well as the chip.
    expect(find.text('Punjab'), findsWidgets);
    expect(find.text('Not selected yet'), findsNothing);

    await tester.enterText(
      find.byType(TextField).first,
      'my cheque bounced what do I do',
    );
    await tester.tap(find.text('Find guidance'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Cheque dishonour'));
    await tester.pumpAndSettle();
    expect(find.text('Note for your province: Punjab'), findsOneWidget);
    expect(find.textContaining('You selected Punjab'), findsOneWidget);
  });

  testWidgets('guide without a province prompts to select one', (tester) async {
    tester.view.physicalSize = const Size(1200, 4200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await pumpApp(tester);
    await tester.tap(find.text('Guides'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('FIR and police complaint'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('You have not selected a province yet'),
      findsOneWidget,
    );
  });

  testWidgets('ticking guide steps updates preparation progress', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 4200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await pumpApp(tester);
    await tester.tap(find.text('Guides'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('FIR and police complaint'));
    await tester.pumpAndSettle();
    expect(find.text('Your preparation'), findsOneWidget);
    expect(find.textContaining('of'), findsWidgets);

    final firstCheckbox = find.byType(Checkbox).first;
    await tester.ensureVisible(firstCheckbox);
    await tester.tap(firstCheckbox);
    await tester.pumpAndSettle();
    expect(find.textContaining('Preparation: 1 of'), findsOneWidget);
    expect(find.text('Reset ticks for this guide'), findsOneWidget);

    await tester.tap(find.text('Reset ticks for this guide'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Preparation: 0 of'), findsOneWidget);
  });

  testWidgets('important date can be added on the Saved tab', (tester) async {
    tester.view.physicalSize = const Size(1200, 4200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await pumpApp(tester);
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('Important dates'), findsOneWidget);
    expect(find.text('No dates saved yet.'), findsOneWidget);

    // Empty title is refused with a clear message.
    await tester.tap(find.text('Add date'));
    await tester.pumpAndSettle();
    expect(find.text('Write a name for this date first.'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextField, 'Name this date'),
      'Court date on notice',
    );
    await tester.tap(find.text('Add date'));
    await tester.pumpAndSettle();
    expect(find.text('Court date on notice'), findsOneWidget);
    expect(find.textContaining('Today'), findsOneWidget);
    expect(find.text('Upcoming dates: 1'), findsOneWidget);
    expect(
      find.textContaining('does not work out any legal deadline'),
      findsOneWidget,
    );
  });

  testWidgets('visit log entry can be added and deleted on Saved tab', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Visit and call log'),
      200,
      scrollable: scrollable,
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('does not contact anyone'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('No visits or calls saved yet.'),
      100,
      scrollable: scrollable,
    );
    await tester.pumpAndSettle();
    expect(find.text('No visits or calls saved yet.'), findsOneWidget);

    // Empty place is refused with a clear message.
    await tester.ensureVisible(find.text('Add to log'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to log'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Write the place or office first.'),
      100,
      scrollable: scrollable,
    );
    await tester.pumpAndSettle();
    expect(find.text('Write the place or office first.'), findsOneWidget);

    final placeField = find.widgetWithText(
      TextField,
      'Place or office (required)',
    );
    await tester.ensureVisible(placeField);
    await tester.pumpAndSettle();
    await tester.enterText(placeField, 'Police station');
    final personField = find.widgetWithText(
      TextField,
      'Person met or spoken to (optional)',
    );
    await tester.ensureVisible(personField);
    await tester.pumpAndSettle();
    await tester.enterText(personField, 'Duty officer');

    await tester.ensureVisible(find.text('Add to log'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to log'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Police station'),
      100,
      scrollable: scrollable,
    );
    await tester.pumpAndSettle();
    expect(find.text('Police station'), findsOneWidget);
    expect(find.textContaining('Person: Duty officer'), findsOneWidget);
    expect(find.text('Saved entries: 1'), findsOneWidget);

    await tester.ensureVisible(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    expect(find.text('Police station'), findsNothing);
    // The empty message sits above the current scroll position now.
    await tester.scrollUntilVisible(
      find.text('No visits or calls saved yet.'),
      -100,
      scrollable: scrollable,
    );
    await tester.pumpAndSettle();
    expect(find.text('No visits or calls saved yet.'), findsOneWidget);
  });
}
