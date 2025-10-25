import 'package:flutter/material.dart';
import 'package:food_delivery/shared/button.dart';
import 'package:food_delivery/components/text_field.dart';

class RegisterPage extends StatefulWidget {

  final void Function()? changePage;

  const RegisterPage({
    super.key, required this.changePage
  });

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();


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
            Text("Register your account", style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontSize: 15.0
            ),),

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

            // confirm password section
            MyTextField(
              controller: _confirmPasswordController, 
              hintText: "Confirm your password", 
              obscurText: true
            ),

            const SizedBox(height: 25.0,),
        
            // button sing in
            MyButton(
              text: "Sign Up",
              onTap: (){},
            ),

            const SizedBox(height: 25,),

            // Alreadys have an account => login then
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Alreadys have an account ?",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary
                  ),
                ),
                const SizedBox(width: 10.0,),
                GestureDetector(
                  onTap: widget.changePage,
                  child: Text(
                    "Login Now",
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