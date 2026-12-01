import 'package:flutter/material.dart';
import 'package:wisata_candi_charles/screens/home_screen.dart';
import 'package:wisata_candi_charles/screens/favorite_screen.dart';
import 'package:wisata_candi_charles/screens/profile_screen.dart';
import 'package:wisata_candi_charles/screens/search_screen.dart';
import 'package:wisata_candi_charles/screens/sign_in_screen.dart';
import 'package:wisata_candi_charles/screens/sign_up_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wisata Candi',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      //home: DetailScreen(candi: candiList[5]),
      // home: ProfileScreen(),
      home: MainScreen(),
      initialRoute: "/",
      routes: {
        "/homescreen": (context) => const HomeScreen(),
        "/sign_in": (context) => const SignInScreen(),
        "/sign_up": (context) => const SignUpScreen(),
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // TODO 1 : Buat state
    int _currentIndex = 0;
    final List<Widget> _children = [
      HomeScreen(),
      SearchScreen(),
      FavoriteScreen(),
      ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    // TODO 2 : Buat prop body
    body: _children[_currentIndex],
    
    // TODO 3 : Button nav bar 
    bottomNavigationBar: Theme(
      data: Theme.of(context).copyWith(
        canvasColor: Colors.deepPurple,
        primaryColor: Colors.white,
        ),
        child: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, color: Colors.lightBlueAccent[100]),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search, color: Colors.blue),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search, color: Colors.blue),
              label: 'Favorite',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search, color: Colors.blue),
              label: 'Profile',),
          ],
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.blue[500],
          showUnselectedLabels: true,
      ),

    ),
    // TODO 4 : Buat data dan child dari theme
    );
  }
}
