import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'consts/consts.dart';
import 'controller/environment.dart';
import 'views/auth_screen/splash_screen.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final deviceInfo = DeviceInfoPlugin();
  bool isEmulator = false;
  bool isLocalNetwork = false;

  if (Platform.isAndroid) {
    final androidInfo = await deviceInfo.androidInfo;
    isEmulator = androidInfo.isPhysicalDevice == false;
  } else if (Platform.isIOS) {
    final iosInfo = await deviceInfo.iosInfo;
    isEmulator = iosInfo.isPhysicalDevice == false;
  }

  // Set this based on your local development flag
  isLocalNetwork = !isEmulator && kDebugMode;
  EnvironmentConfig.init(
    isEmulator: isEmulator,
    isLocalNetwork: isLocalNetwork,
  );
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: ThemeData(
          scaffoldBackgroundColor: Colors.transparent,
          appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent),
          iconTheme: const IconThemeData(
            color: darkFontGrey,
          ),
          fontFamily: regular),
      home: const SplashScreen(),
    );
  }
}
