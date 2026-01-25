import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media_app/features/auth/presentation/cubits/auth_cubit.dart';

import '../components/my_button.dart';
import '../components/my_text_field.dart';

class RegisterPage extends StatefulWidget {
  final void Function() togglePages;
  const RegisterPage({super.key, required this.togglePages});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailController = TextEditingController();
  final pwController = TextEditingController();
  final nameController = TextEditingController();
  final confirmPwController = TextEditingController();


  void register()  {
    final email = emailController.text.trim();
    final pw = pwController.text.trim();
    final name = nameController.text.trim();
    final cfpw = confirmPwController.text.trim();

    final authCubit = context.read<AuthCubit>();

    if (name.isNotEmpty &&
        email.isNotEmpty &&
        pw.isNotEmpty &&
        cfpw.isNotEmpty) {
      if (pw == cfpw) {
        authCubit.register(name, email, pw);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Password and confirm password do not match")),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
    }
  }

   @override
   @override
   void dispose() {
     nameController.dispose();
     pwController.dispose();
     emailController.dispose();
     confirmPwController.dispose();
     super.dispose();
   }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_open_rounded,size: 80,color: Theme.of(context).colorScheme.primary ),

                const SizedBox(height: 50,),

                Text("Lets create an account for you ", style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize:  16 ),),

                const SizedBox(height: 25,),
                MyTextField(controller: nameController, hintText: "Name", obSecureText: false),
                const SizedBox(height: 16,),
                MyTextField(controller: emailController, hintText: "Email", obSecureText: false),
                const SizedBox(height: 16,),
                MyTextField(controller: pwController, hintText: "Password", obSecureText: true),
                const SizedBox(height: 16,),
                MyTextField(controller: confirmPwController, hintText: "Confirm Password", obSecureText: true),
                const SizedBox(height: 25,),
                MyButton(onTap: register, text: "Register"),

                const SizedBox(height: 40,),
                Row(
                  children: [
                    Text("Already member ?", style: TextStyle(color: Theme.of(context).colorScheme.tertiary),),
                    GestureDetector(
                        onTap: widget.togglePages,
                        child: Text("Login now", style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary, fontWeight: FontWeight.bold),)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

