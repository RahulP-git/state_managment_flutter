import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management/states/providers/provider_test2/provider_state.dart';
import 'package:state_management/states/providers/provider_test2/provider_state_view.dart';

void main(){
  runApp(
    ChangeNotifierProvider(
      create: (context) => CounterProviderTest2(),
      child:  MyApp(), // Now EVERYTHING inside MyApp can see the provider
    ),);
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "State Management",
      home: CounterAppTest2(),
    );
  }
}