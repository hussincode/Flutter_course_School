import 'package:first/Pages/GridPage.dart';
import 'package:first/Pages/Profile.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {


    return Scaffold(
      
      
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
        leading: Icon(Icons.navigation),
        title: const Text('My App'),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        spacing: 5,
        children: [
          Text("data"),            
          Text("data"),
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> DashboardScreen()));
          }, icon: Icon(Icons.icecream_outlined)),
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> GridPage()));
          }, icon: Icon(Icons.lock_clock)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            spacing: 5,
            children: [
              Text("data"),
              Text("data")
            ],
          ),
         Text("data"),            
          Text("data"),
        ],
      ),
      

      // Bottom navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.lightBlue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Setting'),
        ],
      ),
    );
  }
}
