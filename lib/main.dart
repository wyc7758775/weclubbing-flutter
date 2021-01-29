import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/constants/env.dart';

import 'package:weclubbing/routes/app/pages/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  Env.init();

  await GetX.init();

  runApp(App());
}
