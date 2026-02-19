import 'package:flutter/material.dart';

import 'build.dart';
import 'custom.dart';
import 'custom_explisit.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bounce Animation Types")),
      body: ListView(
        children: [
          _item(context, "1) Build-in Implicit", const BuiltInExplicit()),
          _item(context, "2) Custom Implicit", const CustomImplicit()),
          _item(context, "3) Build-in Explicit", const BuiltInExplicit()),
          _item(context, "4) Custom Explicit", const CustomExplicit()),
        ],
      ),
    );
  }

  Widget _item(BuildContext context, String title, Widget page) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward),
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
    );
  }
}
