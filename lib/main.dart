import 'package:gptbanq/Config/Custom_route.dart';
import 'package:gptbanq/Config/bloc/app_bloc.dart';
import 'package:gptbanq/Models/application.dart';
import 'package:gptbanq/firebase/firebase_service.dart';
import 'package:gptbanq/service/analytics_route_observer.dart';
import 'package:gptbanq/service/analytics_service.dart';

import 'package:gptbanq/utils/strings.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseService.instance.initialize();
  await AnalyticsService.instance.initialize();
  // if (await Permission.location.isGranted) {
  //   LocationService().getCurrentLocation();
  // }

  // geo.Geolocator.getServiceStatusStream().listen((geo.ServiceStatus status) {
  //   LocationService().check();
  // });

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AnalyticsRouteObserver _analyticsRouteObserver =
      AnalyticsRouteObserver();

  // This widget is the root of your application.
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(414, 896),
        builder: (_, child) => BlocProvider(
              create: (context) => AppBloc(),
              child: MaterialApp(
                title: Strings.appName,
                debugShowCheckedModeBanner: false,
                onGenerateRoute: generatroutecustomRoute,
                initialRoute: '/',
                navigatorKey: Application.navKey,
                navigatorObservers: [_analyticsRouteObserver],
                theme: ThemeData(
                  colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
                  useMaterial3: true,
                ),
              ),
            ));
  }
}
