import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media_app/features/profile/presentation/pages/profile_page.dart';
import '../../../auth/presentation/cubits/auth_cubit.dart';
import 'my_drawer_tile.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
    backgroundColor: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal:  25.0),
          child: Column(children: [
          const SizedBox(height: 50,),

          Icon(
                 Icons.person,
            size:  80,
            color:  Theme.of(context).colorScheme.primary ,
          ),


          Padding(
            padding: const EdgeInsets.only(top: 30),
            child: MyDrawerTile(title: "H O M E", icon: Icons.home, onTap: (){}),
          ),
          MyDrawerTile(title: "P R O F I L E", icon: Icons.person_2_outlined, onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> ProfilePage()));
          }),
          MyDrawerTile(title: "S E A R C H", icon: Icons.search, onTap: (){}),
          MyDrawerTile(title: "S E T T I N G", icon: Icons.settings, onTap: (){}),
          const Spacer(),
          MyDrawerTile(title: "L O G O U T", icon: Icons.logout, onTap: (){
            context.read<AuthCubit>().logout();
          }),



                ],),
        ),),
    );
  }
}
