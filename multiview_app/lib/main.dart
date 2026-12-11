import 'package:material_ui/material_ui.dart';
import 'package:multiview_app/Widgets/login_widget.dart';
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
    );
  }
}

// Main navigation and its three pages.
class MainTabBar extends StatefulWidget {
  const MainTabBar({super.key});

  @override
  State<MainTabBar> createState() => _MainTabBarState();
}

class _MainTabBarState extends State<MainTabBar> {
  int _selectedIndex = 0;

  late final List<Widget> _pages = [
    const MyHomePage(title: 'Home'),
    const Center(child: Text('Search', style: TextStyle(fontSize: 40))),
    const ProfilePage(),
  ];

  void _onItemTapped(int index) {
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
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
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

// Home page content.
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                  icon: const CircleAvatar(
                    child: Icon(Icons.person),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        IconButton(onPressed: () {}, icon: const CircleAvatar()),
                        IconButton(onPressed: () {}, icon: const CircleAvatar()),
                        IconButton(onPressed: () {}, icon: const CircleAvatar()),
                        IconButton(onPressed: () {}, icon: const CircleAvatar()),
                        IconButton(onPressed: () {}, icon: const CircleAvatar()),
                        IconButton(onPressed: () {}, icon: const CircleAvatar()),
                        IconButton(onPressed: () {}, icon: const CircleAvatar()),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: Text('Multiview Row 1'),
                    ),
                  ),
                  const Divider(
                    color: Colors.black,
                    thickness: 2,
                    height: 2,
                  ),
                  Expanded(
                    child: Center(
                      child: Text('Multiview Row 2'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
