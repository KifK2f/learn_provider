import 'package:flutter/foundation.dart';

class CountProvider with ChangeNotifier { //with ChangeNotifier pour notifier les cangement
  int count = 0;

  incrementCounter(){
    count++;
    notifyListeners(); //  dire à tous ceux qui écoute  ce provider
  }

  decrementCounter(){
    count--;
    notifyListeners(); //  dire à tous ceux qui écoute  ce provider
  }

  resetCounter(){
    count = 0;
    notifyListeners(); //  dire à tous ceux qui écoute  ce provider
  }
}