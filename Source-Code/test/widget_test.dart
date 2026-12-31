import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:evacuationflow/app.dart';

void main() {
  testWidgets('App shell renders navigation', (tester) async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const EvacuationFlowApp());
    await tester.pumpAndSettle();
    expect(find.text('Evacuationflow'), findsOneWidget);
    expect(find.text('Building'), findsOneWidget);
    expect(find.text('Safety'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
  });
}
