import 'package:flutter/material.dart';
import 'package:netflixapp/controller/controller.dart';
import 'package:netflixapp/view/screen/home_screen.dart';
import 'package:netflixapp/view/screen/person_screen.dart';
import 'package:netflixapp/view/screen/search_screen.dart';
import 'package:netflixapp/view/screen/tv_screen.dart';
import 'package:provider/provider.dart';

class BottombabrScreen extends StatefulWidget {
  const BottombabrScreen({super.key});

  @override
  State<BottombabrScreen> createState() => _BottombabrScreenState();
}

class _BottombabrScreenState extends State<BottombabrScreen> {
  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      HomeScreen(),
      TvScreen(),
      SearchScreen(),
      PersonScreen(),
    ];

    return Consumer<Controller>(
      builder: (context, value, child) => Scaffold(
        body: Consumer<Controller>(
          builder: (context, value, child) => pages[value.selecteindex],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: value.selecteindex,
          backgroundColor: Colors.black,
          selectedItemColor: Colors.redAccent,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
            value.changeData(index);
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.tv), label: 'TV Shows'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Person'),
          ],
        ),
      ),
    );
  }
}
