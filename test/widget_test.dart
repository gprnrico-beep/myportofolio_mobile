
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:myportofolio_mobile/main.dart';
import 'package:myportofolio_mobile/providers/auth_provider.dart';
import 'package:myportofolio_mobile/screens/login.dart';

void main() {
  testWidgets('MyApp displays LoginPage', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => AuthProvider(),
        child: const MyApp(),
      ),
    );

    expect(find.byType(LoginPage), findsOneWidget);
  });
}
