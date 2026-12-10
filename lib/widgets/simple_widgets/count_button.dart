import 'package:flutter/material.dart';
import 'package:learn_provider/providers/color_provider.dart';
import 'package:learn_provider/providers/count_provider.dart';
import 'package:provider/provider.dart';

import '../../model/count_type.dart';

class CountButton extends StatelessWidget {
  CountType type;

  CountButton({required this.type});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
        onPressed: (() => handleAction(context)),
      backgroundColor: context.watch<ColorProvider>().color,
      shape: const CircleBorder(),
      heroTag: type,
      child: type.getIcon(),
    );
  }

  handleAction(BuildContext context){
    switch (type) {
      case CountType.increment: context.read<CountProvider>().incrementCounter();
      break;
      case CountType.decrement: context.read<CountProvider>().decrementCounter();
      break;
      case CountType.reset: context.read<CountProvider>().resetCounter();
      break;
    }
  }

}