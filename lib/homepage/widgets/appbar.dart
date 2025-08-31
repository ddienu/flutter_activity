import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.blue,
      title: Text("Lenguajes de programación"),
      centerTitle: true,
      foregroundColor: Colors.white,
      leading: IconButton(
        onPressed: () => {
          Scaffold.of(context).openDrawer()
          },
        icon: Icon(Icons.menu),
        tooltip: "Open menu",
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
