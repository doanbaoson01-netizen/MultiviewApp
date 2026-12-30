import 'package:material_ui/material_ui.dart';
import 'package:multiview_app/Widgets/home_page_widget.dart';
import 'package:multiview_app/Widgets/profile-page_widget.dart';
import 'package:multiview_app/Widgets/youtube_discovery_page.dart';
import 'package:flutter/rendering.dart';
import 'package:multiview_app/Database%20models/user.dart';

void main() {
  // debugPaintSizeEnabled = true;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MainTabBar(),
      // home: const WebViewMultiviewTestPage(),
      // home: const Scaffold(
      //   body: Center(
      //   child: Text('Flutter is working!'),
      //   ),
      // ),
    );
  }
}

class MainTabBar extends StatefulWidget {
  const MainTabBar({super.key});
  @override
  State<MainTabBar> createState() => _MainTabBarState();
}

class _MainTabBarState extends State<MainTabBar> {
  int _selectedIndex = 0;
  int _currentPageIndex = 0;
  bool _isLoggedIn = false;
  User? _currentUser;

  Future<void> Function()? _addCell;
  Future<void> Function(String, int)? _addVideoToNextEmptyCell;

  List<Widget> get _pages => [
    MyHomePage(title: 'Home', currentUser: _currentUser,
      isLoggedIn: _isLoggedIn, onLoginSuccess: (user) {
        setState(() {
          _isLoggedIn = true;
          _currentUser = user;
        });
      },
      onLogout: () {
        setState(() {
          _isLoggedIn = false;
          _currentUser = null;
        });
      },
      onAddCellReady: (addCell, addVideoToNextEmptyCell) {
      _addCell = addCell;
      _addVideoToNextEmptyCell = addVideoToNextEmptyCell;
    },),
    const YoutubeDiscoveryPage(),
    // const Center(
    //   child: Text('Discovery placeholder'),
    // ),
  ];
  void _onItemTapped(int index) {
    if (index == 1) {
      _addCell?.call();
      return;
    }

    setState(() {
      _selectedIndex = index;
      if (index == 0) {
        _currentPageIndex = 0;
      } else if (index == 2) {
        _currentPageIndex = 1;
      } else if (index == 3) {
        _currentPageIndex = 2;
      }
    });
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My App'),
      ),
      body: IndexedStack(
        index: _currentPageIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box),
            label: 'Add Cell',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Discover',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
