import 'package:flutter/material.dart';
import 'package:learn_provider/widgets/pages/color_page.dart';
import 'package:learn_provider/widgets/pages/counter_page.dart';
import 'package:learn_provider/widgets/pages/todo_list.dart';
import 'package:provider/provider.dart';

import '../../providers/color_provider.dart';

class TabPage extends StatelessWidget {

  static List<Icon> icons = const [
    Icon(Icons.numbers),
    Icon(Icons.palette),
    Icon(Icons.list),
  ];

  List<Tab> tabs =  icons.map((icon) => Tab(icon: icon,)).toList();
  TabBar tabBar() => TabBar(tabs: tabs);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: icons.length, 
        child: Scaffold(
          appBar: AppBar(
            title: const Text("Apprendre les providers"),
            backgroundColor: context.watch<ColorProvider>().color, //Chager la couleur de l'apBar selon la couleur choisie
            bottom: tabBar(),
          ),
          body: TabBarView(children: [
            CounterPage(),
            ColorPage(),
            TodoList(),
          ]),
        )
    );
  }

}