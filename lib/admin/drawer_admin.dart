import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              //logo
              DrawerHeader(
                child: Center(
                  child: Icon(
                    Icons.message,
                    size: 60,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
              //homelisttile.
              Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: ListTile(
                  title: const Text("H O M E"),
                  leading: const Icon(Icons.home),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              //settinglisttile.
              Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: ListTile(
                  title: const Text("S E T T I N G E S"),
                  leading: const Icon(Icons.settings),
                  onTap: () {
                    //pop this drawer.
                    Navigator.pop(context);
                    //navigator to settings page.
                   // Navigator.push(
                     //   context,
                       // MaterialPageRoute(
                         // builder: (context) => const SettingPage(),
                        //));
                  },
                ),
              ),
              //logout ist tile.
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0, bottom: 25),
            child: ListTile(
              title: const Text("L O G O U T"),
              leading: const Icon(Icons.logout),
              onTap: () {
              //  logout();
              },
            ),
          ),
        ],
      ),
    );
  }
}
