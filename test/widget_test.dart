import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flive/main.dart';
import 'package:flive/controller/locale_controller.dart';
import 'package:flive/controller/theme_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await GetStorage.init();
    Get.put(ThemeController());
    Get.put(LocaleController());
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('FLive app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FLiveApp());
    await tester.pump();
    expect(find.byType(FLiveApp), findsOneWidget);
  });
}
