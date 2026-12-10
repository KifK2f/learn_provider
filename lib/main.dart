import 'package:flutter/material.dart';
import 'package:learn_provider/providers/color_provider.dart';
import 'package:learn_provider/providers/count_provider.dart';
import 'package:learn_provider/providers/todo_provider.dart';
import 'package:learn_provider/widgets/pages/counter_page.dart';
import 'package:learn_provider/widgets/pages/tab_page.dart';
import 'package:provider/provider.dart';

void main() { // AU moment de lancer l'aplication, je vais vouloir qu'on ait nos providers (ceux qui vont nous donner les données)
  //on va vouloir les initialiser avec un ChangeNotifier
  runApp(
      MultiProvider(providers: [
        ChangeNotifierProvider(create: (_) => CountProvider() ), // _ veut dire que ça n'autra aucun paramètre
        ChangeNotifierProvider(create: (_) => ColorProvider() ),
        ChangeNotifierProvider(create: (_) => TodoProvider() )
      ],
      child: const MyApp(),
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        // primarySwatch: context.watch<ColorProvider>().color,
      ),
      home: TabPage(),
    );
  }
}
