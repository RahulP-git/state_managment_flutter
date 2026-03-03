
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management/states/providers/provider_test2/provider_state.dart';

class CounterAppTest2 extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    final counter=context.watch<CounterProviderTest2>().counter;
    final counterMethod=context.read<CounterProviderTest2>();
    return Scaffold(
body: Center(
  child:
  Row(
    children: [
      Text("Counter:$counter"),
      ElevatedButton(onPressed: (){
        counterMethod.incrementCounter();
      },
          child: Text("+")),
      ElevatedButton(onPressed: (){
        counterMethod.decrementCounter();
      },
          child: Text("-")),
    ],
  ),
),
    );
  }
}