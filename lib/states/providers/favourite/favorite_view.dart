import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management/states/providers/favourite/favorite_provider.dart';
class ProviderView extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    final List item=List.generate(20, (i)=>"${i+1}");
    return ChangeNotifierProvider(create: (_)=>FavoriteProvider(),
    child:
      Scaffold(
appBar: AppBar(
  title: Text("Provider State Management"),
),
      
      body: Padding(padding: const EdgeInsets.all(10),
      child: Column(
        children: [
         Padding(padding: const EdgeInsets.all(10),
         child: Consumer<FavoriteProvider>(builder: (context, provider, child){
           return Text("Favorite List ${provider.FavList.length}");
         }),),

          Expanded(
              child: ListView.builder(
                itemCount: item.length,
                  itemBuilder: (context, index){
                    final items=item[index];
            return ListTile(
            title: Text(items),
              trailing: Consumer<FavoriteProvider>(builder: (context, provider,child){
                return IconButton(
                    onPressed: (){
                      Provider.of<FavoriteProvider>(context,listen: false).toggleFavorite(items);
                    },
                    icon: Icon(
                       provider.isFavorite(items) ?Icons.favorite: Icons.favorite_border,
                      color: Colors.redAccent,
                    ));
              }),
            );
          }))
        ],
      ),
      ),
      )
    );
  }
}