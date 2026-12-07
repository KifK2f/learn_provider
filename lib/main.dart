import 'package:flutter/material.dart';
import 'package:learn_provider/providers/count_provider.dart';
import 'package:learn_provider/widgets/pages/counter_page.dart';
import 'package:provider/provider.dart';

void main() { // AU moment de lancer l'aplication, je vais vouloir qu'on ait nos providers (ceux qui vont nous donner les données)
  //on va vouloir les initialiser avec un ChangeNotifier
  runApp(
      MultiProvider(providers: [
        ChangeNotifierProvider(create: (_) =>CountProvider() ) // _ veut dire que ça n'autra aucun paramètre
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
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(title),
        ),
        body: CounterPage()
    );
  }
}
