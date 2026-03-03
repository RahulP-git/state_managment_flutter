
import 'package:flutter/material.dart';

class FavoriteProvider extends ChangeNotifier{

  final List<String> _favList=[];

  List<String> get FavList=>_favList ;

  bool isFavorite( String item){
    return _favList.contains(item);
  }

  void toggleFavorite( String item){

    if(isFavorite(item)){
      _favList.remove(item);
    }
    else{
      _favList.add(item);
    }
    notifyListeners();
  }
}