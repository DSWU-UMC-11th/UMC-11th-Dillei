import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movielog/data/services/app_info_service.dart';
import 'package:movielog/screens/about_screen.dart';
import 'package:movielog/view_models/about_view_model.dart';
import 'package:provider/provider.dart';

class _FakeAppInfoService extends AppInfoService {
  @override
  Future<String> getVersionLabel() async => '1.0.0 (1)';
}

void main() {
  testWidgets('앱 정보 화면에 버전과 TMDB 출처 문구가 보인다', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider(
          create: (_) => AboutViewModel(_FakeAppInfoService())..load(),
          child: const AboutScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('앱 정보'), findsOneWidget);
    expect(find.text('MovieLog'), findsOneWidget);
    expect(find.text('버전 1.0.0 (1)'), findsOneWidget);
    expect(
      find.text(
        'This product uses the TMDB API but is not endorsed or certified by TMDB.',
      ),
      findsOneWidget,
    );
  });
}