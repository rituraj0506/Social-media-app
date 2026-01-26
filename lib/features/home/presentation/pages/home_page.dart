import 'package:flutter/material.dart';
import '../components/my_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
       actions: [
         // logout button
         // IconButton(onPressed: (){
         //    context.read<AuthCubit>().logout();
         // }, icon: Icon(Icons.logout)),
       ],
      ),
      // DRAWER
      drawer: MyDrawer(

      ),
    );
  }
}
