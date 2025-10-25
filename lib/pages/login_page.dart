import 'package:flutter/material.dart';
import 'package:food_delivery/pages/home_page.dart';
import 'package:food_delivery/shared/button.dart';
import 'package:food_delivery/components/text_field.dart';

class LoginPage extends StatefulWidget {

  final void Function()? changePage;

  const LoginPage({
    super.key, 
    required this.changePage
  });


  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void login() {
    /**
     * firebase backend stuff 
     */

    Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // logo section
            Icon(
              Icons.restaurant_menu_rounded,
              size: 100,
              color: Theme.of(context).colorScheme.inversePrimary
            ),
            
            const SizedBox(height: 25,),
        
            // app slogan 
            Column(
              children: [
                  Text("Food delivery app", style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 15.0
                  ),
                ),
                Text("Log into your account", style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 15.0
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25,),

            // email input section 
            MyTextField(
              controller: _emailController, 
              hintText: "Enter your email", 
              obscurText: false
            ),

            const SizedBox(height: 25.0,),
        
            // password input section
            MyTextField(
              controller: _passwordController, 
              hintText: "Enter your password", 
              obscurText: true
            ),

            const SizedBox(height: 25.0,),
        
            // button sing in
            MyButton(
              text: "Sign In",
              onTap: login,
            ),

            const SizedBox(height: 25,),

            // don't have account => register then
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Not a member ?",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary
                  ),
                ),
                const SizedBox(width: 10.0,),
                GestureDetector(
                  onTap: widget.changePage,
                  child: Text(
                    "Register Now",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.inversePrimary
                    ),
                  ),
                )
              ],
            )

          ],
        ),
      ),
    );
  }
}