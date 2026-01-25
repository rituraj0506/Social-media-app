import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media_app/features/auth/data/firebase_auth_repo.dart';
import 'package:social_media_app/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:social_media_app/features/auth/presentation/cubits/auth_state.dart';
import 'package:social_media_app/themes/light_mode.dart';
import 'features/auth/presentation/pages/auth_page.dart';
import 'features/post/presentation/pages/home_page.dart';


/*

App Root Level

_____________________________
Repositories : for the databases

Bloc Provider for StateManagement
-auth
-profile
-post
-search
-theme


Check Auth State
-- unauthenticated -> auth page(login/register)
-- authenticated  -> homepage


*/

class MyApp extends StatelessWidget {
// auth repo

final authRepo = FirebaseAuthRepo();
 MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    
    return BlocProvider(create: (context) => AuthCubit(authRepo: authRepo)..checkAuth(),
      child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightMode,
      home: BlocConsumer<AuthCubit, AuthState>(builder: (context, state){
        print(state);
        // unauthenticated -> auth page(login/register)
        if(state is Unauthenticated){
        return const AuthPage();
        }
        // if authenticated -> home page
        if(state is Authenticated){
          return const HomePage();
        }

        // loading

        else{
          return Scaffold(
            body: Center(child: CircularProgressIndicator(),),
          );
        }



      }, listener: (context, state){
      if(state is AuthError){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message),),);
      }
      }),
    ),
    );
  }
}
