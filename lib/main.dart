import 'package:flutter/material.dart';
import 'package:news_flutter/src/pages/tabs_page.dart';
import 'package:news_flutter/src/services/news_service.dart';
import 'package:news_flutter/src/theme/tema.dart';
import 'package:provider/provider.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
            create: (_) => new NewsService()) // se ocupa de manera global
      ],
      child: MaterialApp(
          title: 'Material App',
          theme: miTema,
          debugShowCheckedModeBanner: false,
          home: TabsPage()),
    );
  }
}
