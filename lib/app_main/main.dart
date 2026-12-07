import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'configs/env.dart';
import 'router/routers.dart';

void main() {
  runApp(const RewriteApp());
}

class RewriteApp extends StatelessWidget {
  const RewriteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'RewriteApp',
      initialBinding: BindingsBuilder(() {
        Get.put(Env());
      }),
      initialRoute: '/splash',
      getPages: Routers.routes,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
    );
  }
}
