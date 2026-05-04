import 'package:flutter/material.dart';
import 'package:flutter_examen/screens/detail_page.dart';
import 'package:flutter_examen/screens/home_page.dart';
import 'screens/list_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String list = '/list';
  static const String detail = '/detail';

  static Map<String, WidgetBuilder> get routes => {
        home: (BuildContext context) => const Home(),
        list: (BuildContext context) => const ListPage(),
        detail: (BuildContext context) {
          final int index = ModalRoute.of(context)?.settings.arguments as int;
          final String text =
              ModalRoute.of(context)?.settings.arguments as String;
          return DetailPage(index: index, text: text);
        }
      };
}
