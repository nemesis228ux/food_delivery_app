import 'package:flutter/material.dart';
import 'package:food_delivery/auth/login_register_page.dart';
import 'package:food_delivery/components/drawer_tile.dart';
import 'package:food_delivery/pages/settings_page.dart';

class MyDrawer extends StatefulWidget {
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  @override
  Widget build(BuildContext context) {
    // ignore: avoid_unnecessary_containers
    return Container(
      color: Theme.of(context).colorScheme.surface,
      child: Drawer(
        child: Center(
          child: Column(
            children: [
              //logo and restaurant stuff
              Container(
                padding: EdgeInsets.only(top: 100),
                child: Icon(
                  Icons.restaurant_menu_outlined,
                  size: 120,
                ),
              ),
          
              // divider
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Divider(color: Theme.of(context).colorScheme.secondary),
              ),

              const SizedBox(height: 25,),

              // les tile now
              MyDrawerTile(
                icon: Icon(Icons.home), 
                texte: "H O M E", 
                onTap: (){
                  Navigator.pop(context);
                }
              ),
              MyDrawerTile(
                icon: Icon(Icons.settings), 
                texte: "S E T T I N G S", 
                onTap: (){
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsPage()));
                }
              ),

              const Spacer(),

              MyDrawerTile(
                icon: Icon(Icons.logout_sharp), 
                texte: "L O G O U T", 
                onTap: (){
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginOrRegisterPage()));
                }
              ),

              const SizedBox(height: 25.0,)
          
              
            ],
          ),
        ),
      ),
    );
  }
}