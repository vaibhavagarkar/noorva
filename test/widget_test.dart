import 'package:flutter_test/flutter_test.dart';

import 'package:noorva/app/noorva_app.dart';

void main() {
  testWidgets('renders Noorva home experience', (tester) async {
    await tester.pumpWidget(const NoorvaApp());

    expect(find.text('Hey Rakesh'), findsOneWidget);
    expect(find.text('Ask Noorva Anything'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });
}
