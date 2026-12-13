import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kenter_app/main.dart';
import 'package:kenter_app/services/theme_settings.dart';
import 'package:kenter_app/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    ThemeSettings.mode.value = ThemeMode.system;
  });

  test('tema tercihi kaydedilir ve yeniden yüklenir', () async {
    await ThemeSettings.set(ThemeMode.dark);
    ThemeSettings.mode.value = ThemeMode.system;
    await ThemeSettings.load();
    expect(ThemeSettings.mode.value, ThemeMode.dark);
  });

  testWidgets('seçilen koyu tema uygulamaya yansır', (tester) async {
    await ThemeSettings.set(ThemeMode.dark);
    await tester.pumpWidget(const KenterApp());
    await tester.pump();
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    expect(app.darkTheme!.scaffoldBackgroundColor, AppColors.darkBg);
    expect(app.theme!.scaffoldBackgroundColor, AppColors.lightBg);
  });
}
