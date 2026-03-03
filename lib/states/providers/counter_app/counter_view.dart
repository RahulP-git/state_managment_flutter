import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management/states/providers/counter_app/counter_provider.dart';



class CounterApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    //throw UnimplementedError();

    final counter=context.watch<CounterProvider>().counter;
    final counterMethod=context.read<CounterProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text("CounterApp"),
      ),
      body:Center(
        child:
        Column(
          children: [
            Container(
              height: 200,
              width: 200,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
              ),
                child: Text("Count: $counter",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20
                ),)),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: counterMethod.IncrementCounter,
                  child: Container(
                    height: 50,
                    width: 150,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text("+",
                        style: TextStyle(
                        color: Colors.white,
                        fontSize: 20
                    ),),
                  ),
                ),

                InkWell(
                  onTap: counterMethod.DecrementCounter,
                  child: Container(
                    height: 50,
                    width: 150,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text("-",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20
                      ),),
                  ),
                )
              ],
            )
          ],
        ),
      ) ,
    );
  }

}