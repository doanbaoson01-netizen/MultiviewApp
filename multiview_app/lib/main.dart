// import 'package:material_ui/material_ui.dart';
// import 'package:multiview_app/Widgets/home_page_widget.dart';
// import 'package:multiview_app/Widgets/profile-page_widget.dart';
// import 'package:multiview_app/Widgets/youtube_player_test_page.dart';
// import 'package:multiview_app/webview_multiview_test.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: .fromSeed(seedColor: Colors.deepPurple),
//       ),
//       // home: const MainTabBar(),
//       home: const WebViewMultiviewTestPage(),
//       // home: const Scaffold(
//       //   body: Center(
//       //   child: Text('Flutter is working!'),
//       //   ),
//       // ),
//     );
//   }
// }

// class MainTabBar extends StatefulWidget {
//   const MainTabBar({super.key});

//   @override
//   State<MainTabBar> createState() => _MainTabBarState();
// }

// class _MainTabBarState extends State<MainTabBar> {
//   int _selectedIndex = 0;

//   late final List<Widget> _pages = [
//     const MyHomePage(title: 'Home'),
//     const YoutubePlayerTestPage(),
//     const ProfilePage(),
//   ];
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('My App'),
//       ),
//       body: _pages[_selectedIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.search),
//             label: 'Search',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person),
//             label: 'Profile',
//           ),
//         ],
//         currentIndex: _selectedIndex,
//         onTap: _onItemTapped,
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'webview_multiview_test.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WebViewMultiviewTestPage(),
    ),
  );
}




