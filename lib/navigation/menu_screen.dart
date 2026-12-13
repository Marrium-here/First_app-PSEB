import 'dart:core';

import 'package:firstpoject/navigation/menu.dart';
import 'package:material_ui/material_ui.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  get index => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Menu"), backgroundColor: Colors.blue),
      body: ListView.builder(
        itemCount: item.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Icon(item[index].icon),
              title: Text(item[index].name),
              subtitle: Text(item[index].description),
              trailing: Text(item[index].price.toString()),
            ),
          );
        },
      ),
    );
  }
}
