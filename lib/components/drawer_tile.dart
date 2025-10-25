import 'package:flutter/material.dart';

class MyDrawerTile extends StatelessWidget {

  final Icon icon;
  final String texte;
  final void Function()? onTap;
  
  const MyDrawerTile({
    super.key,
    required this.icon,
    required this.texte,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ListTile(
        leading: icon,
        title: Text(
          texte,
          style: TextStyle(
            color: Theme.of(context).colorScheme.inversePrimary,
            fontWeight: FontWeight.bold
          ),
        ),
        iconColor: Theme.of(context).colorScheme.inversePrimary,
      ),
    );
  }
}