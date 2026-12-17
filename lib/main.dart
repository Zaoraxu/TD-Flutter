import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'bindings/app_binding.dart';
import 'screens/product_list_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AppBinding().dependencies();
  runApp(const BoutiqueApp());
}

class BoutiqueApp extends StatelessWidget {
  const BoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Boutique du TD',
        debugShowCheckedModeBanner: false,
        navigatorKey: Get.key,
        navigatorObservers: [GetObserver()],
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5C4DB1)),
          scaffoldBackgroundColor: const Color(0xFFF8F7FC),
        ),
        home: const ProductListScreen(),
      );
}
