import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:si/app/app.dart';
import 'package:si/core/constants/app_strings.dart';

void main() {
  testWidgets('SI shell shows Home and switches tabs', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ProviderScope(child: SiApp()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('SI is listening'), findsOneWidget);
    expect(
      find.text(AppStrings.disclaimer, skipOffstage: false),
      findsWidgets,
    );

    await tester.tap(find.byTooltip(AppStrings.navDreams));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('No dreams yet'), findsOneWidget);

    await tester.tap(find.byTooltip(AppStrings.navReadings));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Card pull'), findsOneWidget);
    expect(find.text('Numerology', skipOffstage: false), findsOneWidget);

    await tester.tap(find.byTooltip(AppStrings.navProfile));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Guest seeker'), findsOneWidget);
    expect(find.text('Dark'), findsOneWidget);
  });

  testWidgets('theme toggle switches to light mode', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ProviderScope(child: SiApp()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.byTooltip(AppStrings.navProfile));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.text('Light'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.light);
  });
}
