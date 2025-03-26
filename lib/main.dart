
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mgo_client/utils/Global.dart';
import 'package:mgo_client/widget/MgoApp.dart';

// import 'widget/demo.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized(); 
  Global.init();
  runApp(const MgoApp());
}