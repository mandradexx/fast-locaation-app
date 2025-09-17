// main.dart
import 'package:flutter/material.dart';

import 'package:projeto_flutter/src/http/custom_dio.dart';
import 'package:projeto_flutter/src/modules/home/controller/home_controller.dart'; // Importa o HomeController
import 'package:projeto_flutter/src/modules/home/repositories/address_repository.dart';
import 'package:projeto_flutter/src/modules/home/service/address_service.dart';
import 'package:projeto_flutter/src/modules/history/controller/history_controller.dart'; // Importa o HistoryController
import 'package:projeto_flutter/src/modules/initial/page/initial_page.dart';
import 'package:projeto_flutter/src/modules/home/page/home_page.dart';
import 'package:projeto_flutter/src/modules/history/page/history_page.dart';
import 'package:projeto_flutter/src/routes/app_routes.dart';
import 'package:projeto_flutter/src/shared/storage/app_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dio = CustomDio().dio;
    final addressRepository = AddressRepository(dio);
    final addressService = AddressService(addressRepository);
    final homeController = HomeController(addressService, addressRepository);
    final historyController = HistoryController(addressRepository);

    return MaterialApp(
      title: 'FastLocation',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.initial,
      routes: {
        AppRoutes.initial: (context) => const InitialPage(),
        AppRoutes.home: (context) => HomePage(controller: homeController),
        AppRoutes.history: (context) => HistoryPage(controller: historyController),
      },
    );
  }
}