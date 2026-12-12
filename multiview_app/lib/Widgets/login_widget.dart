import 'package:material_ui/material_ui.dart';
import 'package:multiview_app/Widgets/register_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     appBar: AppBar(title: const Text('Login'),
  //
  //     ),
  //     body: Stack(
  //         children: [
  //           Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, mainAxisSize: MainAxisSize.min,
  //             children: [
  //               SizedBox(width: 300, child: TextField(
  //                 decoration: InputDecoration(labelText: 'Username', border: OutlineInputBorder()),),),
  //
  //               SizedBox(height: 16,),
  //
  //               SizedBox(width: 300, child: TextField(
  //                 decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder()),),),
  //
  //               SizedBox(height: 16,),
  //               ElevatedButton(onPressed: () {}, child: Text('Login'))
  //             ],),),
  //           Positioned(top: 100, left: 0, right: 0, child: Center(
  //             child: Container(width: 150, height: 150, decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2)),),
  //           ),)
  //         ]
  //
  //     ),
  //   );
  // }
}

class _LoginPageState extends State<LoginPage>{
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // 2. Tracks whether the password is hidden
  bool _obscurePassword = true;
  @override
  void dispose() {
    // Always dispose controllers when the widget is removed
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  void _handleLogin() {
    final username = _usernameController.text;
    final password = _passwordController.text;
    // Use username and password for authentication
    debugPrint('Username: $username, Password: $password');
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login'),

    ),
    body: Stack(
        // children: [
        //   Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, mainAxisSize: MainAxisSize.min,
        //     children: [
        //       SizedBox(width: 300, child: TextField(
        //         decoration: InputDecoration(labelText: 'Username', border: OutlineInputBorder()),),),
        //
        //         SizedBox(height: 16,),
        //
        //         SizedBox(width: 300, child: TextField(
        //           decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder()),),),
        //
        //         SizedBox(height: 16,),
        //         ElevatedButton(onPressed: () {}, child: Text('Login'))
        //     ],),),
        //     Positioned(top: 100, left: 0, right: 0, child: Center(
        //       child: Container(width: 150, height: 150, decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2)),),
        //     ),)
        // ]
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
              SizedBox(
              width: 300,
                child: TextField(
                  controller: _usernameController,
                    decoration: const InputDecoration(
                    labelText: 'Username',
                    hintText: "example1@gmail.com",
                    border: OutlineInputBorder(),
                  ),
                ),
              ), const SizedBox(height: 16),
                SizedBox(
                  width: 300,
                  child: TextField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                        labelText: 'Password',
                        hintText: "password",
                        border: const OutlineInputBorder(),
                        // Toggle button to show/hide password
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        )
                    )

                  ),

                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _handleLogin,
                  child: const Text('Login'),
                ),
                ElevatedButton(
                    onPressed:(){
                      Navigator.push(context,MaterialPageRoute<void>(
                        builder: (context) => const RegisterPage(),
                      ));
                    },
                  child: const Text("Register"),
                )
              ],
            ),
          ),
          Positioned(
            top: 100,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}