import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'fragments/tiktok.dart';
import 'fragments/youtube.dart';
import 'fragments/about.dart';
import 'fragments/download.dart';

import 'services/notification.dart';

import 'screens/wellcome.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@drawable/logo');
  const DarwinInitializationSettings initializationSettingsIOS =
      DarwinInitializationSettings();
  const InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
    iOS: initializationSettingsIOS,
  );

  await flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
    onDidReceiveNotificationResponse:
        (NotificationResponse notificationResponse) async {
          // print('Notification tapped: ${notificationResponse.payload}');
        },
  );

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyApp();
}

class _MyApp extends State<MyApp> {
  Future<void> req() async {
    await requestStoragePermission();
  }

  @override
  void initState() {
    super.initState();

    req();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'Archflow',
      theme: CupertinoThemeData(
        brightness: Brightness.dark,
        primaryColor: CupertinoColors.activeBlue,
        scaffoldBackgroundColor: CupertinoColors.black,
      ),

      routes: {
        '/': (context) => Wellcome(),
        '/home': (context) => BottomTabs(),
      },

      initialRoute: "/",
    );
  }
}

class BottomTabs extends StatefulWidget {
  const BottomTabs({super.key});

  @override
  State<BottomTabs> createState() => _BottomTabs();
}

class _BottomTabs extends State<BottomTabs> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = [
    CupertinoTabView(builder: (context) => Tiktok()),
    CupertinoTabView(builder: (context) => Youtube()),
    CupertinoTabView(builder: (context) => About()),
    CupertinoTabView(builder: (context) => PhotoGridPage()),
  ];

  void onItemTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.tiktok, size: 30),
            label: "Tiktok",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle, size: 30),
            label: "Youtube",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info, size: 30),
            label: "About",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_3x3, size: 30),
            label: "Grid",
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: onItemTap,
      ),
      tabBuilder: (BuildContext context, int index) {
        return _pages[index];
      },
    );
  }
}
