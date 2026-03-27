import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart'; // Import sqflite_common_ffi for desktop
import 'package:todo/services/theme_services.dart';
import 'package:todo/ui/pages/home_page.dart';
import 'package:todo/ui/theme.dart';

import 'db/db_helper.dart';

void main() async {
  // Initialize binding for Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the database for desktop platforms (sqflite_common_ffi)
  sqfliteFfiInit();  // Ensure the SQLite library is properly initialized for desktop
  databaseFactory = databaseFactoryFfi; // Set the database factory to ffi for desktop platforms

  // Initialize DB and other services like GetStorage
  await DBHelper.initDb();  // Initialize database
  await GetStorage.init();   // Initialize GetStorage for storing settings/preferences

  // Run the app
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: Themes.light,  // Light theme
      darkTheme: Themes.dark,  // Dark theme
      themeMode: ThemeServices().theme,  // Set the theme mode
      title: 'Flutter Todo App',  // Application title
      debugShowCheckedModeBanner: false,  // Hide the debug banner
      home: const HomePage(),  // Set the HomePage as the home screen
    );
  }
}
