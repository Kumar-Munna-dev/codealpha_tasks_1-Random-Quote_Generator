import 'package:codealpha_random_quote_generator/app_theme/app_theme.dart';
import 'package:codealpha_random_quote_generator/data_handler/all_file_provider.dart';
import 'package:codealpha_random_quote_generator/ui_screen/home_screen.dart';
import 'package:codealpha_random_quote_generator/ui_screen/library_screen.dart';
import 'package:codealpha_random_quote_generator/ui_screen/setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppTheme()),
        ChangeNotifierProvider(create: (_) => AllFileProvider()),
      ],
      // FIX #4: added const to avoid unnecessary instantiation.
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppTheme>(
      builder: (context, provider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: provider.lightTheme,
          darkTheme: provider.darkTheme,
          themeMode: provider.themeMode,
          // FIX #4: added const.
          home: const Main(),
        );
      },
    );
  }
}

class Main extends StatefulWidget {
  const Main({super.key});

  @override
  State<Main> createState() => _MainState();
}

class _MainState extends State<Main> {
  int indexSelector = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    LibraryScreen(),
    SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: pages[indexSelector],
        bottomNavigationBar: NavigationBar(
          onDestinationSelected: (index) {
            setState(() {
              indexSelector = index;
            });
          },
          selectedIndex: indexSelector,
          destinations: const [

            NavigationDestination(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.library_add),
              label: 'Library',
            ),

            NavigationDestination(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}