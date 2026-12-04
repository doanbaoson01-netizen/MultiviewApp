import 'package:material_ui/material_ui.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login'),

      ),
      body: Stack(
          children: [
            Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(width: 300, child: TextField(
                  decoration: InputDecoration(labelText: 'Username', border: OutlineInputBorder()),),),

                SizedBox(height: 16,),

                SizedBox(width: 300, child: TextField(
                  decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder()),),),

                SizedBox(height: 16,),
                ElevatedButton(onPressed: () {}, child: Text('Login'))
              ],),),
            Positioned(top: 100, left: 0, right: 0, child: Center(
              child: Container(width: 150, height: 150, decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2)),),
            ),)
          ]

      ),
    );
  }
}