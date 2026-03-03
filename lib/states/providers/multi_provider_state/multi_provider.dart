
import 'package:flutter/cupertino.dart';

class MultiProvider extends ChangeNotifier{

  int _counter=0;
  final List<String> _FaveList=[];
  get FaveList=>_FaveList;
  int get counter =>_counter;

  void incrementCounter(){
    _counter++;
    notifyListeners();
  }

  void decrementCounter(){
    _counter--;
    notifyListeners();
  }

  bool isFavorite( String item){
    return _FaveList.contains(item);
  }

  void ToggleFavlist(String item){
    if(isFavorite(item)){
      _FaveList.remove(item);
    }
    else{
      _FaveList.add(item);
    }
  }
}