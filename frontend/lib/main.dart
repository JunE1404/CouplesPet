import 'dart:io';

import 'package:flutter/material.dart';
import 'zones/base.dart';
import 'zones/zones.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'services/storage.dart';
import 'services/requests.dart';
import 'services/pet.dart';
import 'classes/feedingMG.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final httpc = HttpClient();
  final String baseUrl = "127.0.0.1";
  final int bePort = 8989;

  runApp(
    MultiProvider(
      providers: [
        Provider<StorageService>(create: (_) => StorageService(prefs)),
        Provider<RequestService>(
          create: (_) => RequestService(httpc, baseUrl, bePort),
        ),

        ChangeNotifierProvider<AppState>(create: (_) => AppState()),
        ChangeNotifierProvider<FeedingMGState>(
          create: (context) => FeedingMGState(context.read<StorageService>()),
        ),
        ChangeNotifierProvider<PetProvider>(
          create: (context) => PetProvider(
            context.read<StorageService>(),
            context.read<RequestService>(),
          ),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class AppState extends ChangeNotifier {
  Zone _currZone = home;
  Zone get zone => _currZone;

  void switchZone(Zone zone) {
    _currZone = zone;
    notifyListeners(); // triggers rebuilds in watching widgets
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              // Header at top
              Align(alignment: Alignment.topLeft, child: state.zone.header),

              // Center content takes remaining space
              Expanded(
                child: Align(
                  alignment: Alignment.center,
                  child: state.zone.content,
                ),
              ),

              // Footer at bottom
              Align(alignment: Alignment.bottomLeft, child: state.zone.footer),
            ],
          ),
        ),
      ),
    );
  }
}
