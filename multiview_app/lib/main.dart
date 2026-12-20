import 'package:material_ui/material_ui.dart';
import 'package:multiview_app/Widgets/home_page_widget.dart';
import 'package:multiview_app/Widgets/profile-page_widget.dart';

void main() {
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

  Future<void> Function()? _addCell;

  late final List<Widget> _pages = [
    MyHomePage(title: 'Home', onAddCellReady: (addCell) {
      _addCell = addCell;
    },),
    const ProfilePage(),
  ];
  void _onItemTapped(int index) {
    if (index == 1) {
      _addCell?.call();
      return;
    }

    setState(() {
      _selectedIndex = index;
    });
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My App'),
      ),
      body: IndexedStack(
        index: _selectedIndex == 2?1 : 0,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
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
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
