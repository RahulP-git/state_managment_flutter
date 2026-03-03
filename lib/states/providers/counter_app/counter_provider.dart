

import 'package:flutter/cupertino.dart';

class CounterProvider extends ChangeNotifier{

  int _counter=0;
  int get counter=>_counter;

  void IncrementCounter(){
    _counter++;
    notifyListeners();
  }

  void DecrementCounter(){
    if(_counter>0) {
      _counter--;
      notifyListeners();
    }
  }
}