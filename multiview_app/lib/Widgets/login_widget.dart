import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hashlib/codecs.dart';
import 'package:hashlib/hashlib.dart';
import 'package:material_ui/material_ui.dart';
import 'package:multiview_app/Database%20models/user.dart';
import 'package:multiview_app/Widgets/home_page_widget.dart';
import 'package:multiview_app/Widgets/register_widget.dart';
import 'package:multiview_app/user_handler.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.onAddCellReady, required this.onLoginSuccess});

  final Function(User) onLoginSuccess;

  final void Function(
    Future<void> Function(),
    Future<void> Function(String, int),
  ) onAddCellReady;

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
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final UserHandler userHandler=UserHandler();
  final _formKey = GlobalKey<FormState>();

  // 2. Tracks whether the password is hidden
  bool _obscurePassword = true;

  String? _savedUsername;
  String? _savedPassword;


  final FocusNode _usernameFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  @override
  void initState() {
    super.initState();
    _loadSavedCredentials();
    _usernameFocusNode.addListener(_onUsernameFocusChange);
  }
  void _onUsernameFocusChange() {
    if (_usernameFocusNode.hasFocus) {
      _loadSavedCredentials();
    }
  }
  Future<void> _loadSavedCredentials() async {
    final username = await _secureStorage.read(key: 'saved_username');
    final password = await _secureStorage.read(key: 'saved_password');

    if (!mounted) return;
    setState(() {
      _savedUsername = (username != null && username.isNotEmpty) ? username : null;
      _savedPassword = (password != null && password.isNotEmpty) ? password : null;
    });
  }

  Future<void> _saveCredentials() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    if (username.isEmpty && password.isEmpty) return;

    await _secureStorage.write(key: 'saved_username', value: username);
    await _secureStorage.write(key: 'saved_password', value: password);

    if (!mounted) return;
    setState(() {
      _savedUsername = username.isNotEmpty ? username : null;
      _savedPassword = password.isNotEmpty ? password : null;
    });
  }

  void _applySavedCredentials() {
    if (_savedUsername != null) {
      _usernameController.text = _savedUsername!;
    }
    if (_savedPassword != null) {
      _passwordController.text = _savedPassword!;
    }
    _dismissPopup();
    // Dismiss the popup after selecting
    // _usernameFocusNode.unfocus();
    // _passwordFocusNode.unfocus();
  }

  void _dismissPopup() {
    _usernameFocusNode.unfocus();
    _passwordFocusNode.unfocus();
    FocusManager.instance.primaryFocus?.unfocus();
  }
  @override
  void dispose() {
    _usernameFocusNode.removeListener(_onUsernameFocusChange);
    // Always dispose controllers when the widget is removed
    _usernameController.dispose();
    _passwordController.dispose();
    _usernameFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }
  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    List<User> received_users=[];
    final username = _usernameController.text;
    final password = _passwordController.text;
    received_users= await userHandler.getUserData();

    User? matchedUser;
    for (final user in received_users) {
      if (user.Username == username) {
        matchedUser = user;
        break;
      }
    }

    if (matchedUser == null) {
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Login Failed'),
          content: const Text('Invalid username or password.'),
          actions: [
            TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }
    final user = matchedUser;

    final ok = argon2Verify(user.PasswordHash, toUtf8(password));
    if (ok) {
      await _saveCredentials();

      if (!mounted) return;
      widget.onLoginSuccess(matchedUser);
      Navigator.of(context).pop();

      showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Login Successful'),
        content: Text('Welcome ${user.Username}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
          ],
        ),
      );
    }

    else{
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Login Failed'),
          content: const Text('Invalid username or password.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
    // Use username and password for authentication
    debugPrint('Username: $username, Password: $password');
  }

  Widget _buildAutofillPopup({
    required double width,
    required Iterable<String> options,
    required VoidCallback onSelect,
  }) {
    return Align(
      alignment: Alignment.topLeft,
      child: Material(
        elevation: 4.0,
        borderRadius: BorderRadius.circular(8),
        child: SizedBox(
          width: width,
          child: ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: options.length,
            itemBuilder: (context, index) {
              final option = options.elementAt(index);
              return ListTile(
                dense: true,
                leading: const Icon(Icons.key, size: 18),
                title: Text(option),
                subtitle: const Text('Saved credential'),
                onTap: onSelect,
              );
            },
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return
      GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: _dismissPopup,
          child:
      Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
    body: Stack(
        children: [
          Center(
            child: Form(
              key: _formKey,
              child:
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
              SizedBox(
              width: 300,
                child: RawAutocomplete<String>(
                  textEditingController: _usernameController,
                    focusNode: _usernameFocusNode,
                    optionsBuilder: (TextEditingValue textEditingValue){
                      if (_savedUsername == null) return const Iterable<String>.empty();

                      if (_savedUsername!

                          .toLowerCase()

                          .contains(textEditingValue.text.toLowerCase())) {

                        return [_savedUsername!];

                      }

                      return const Iterable<String>.empty();
                    },
                    optionsViewBuilder: (context, onSelected, options){
                      return _buildAutofillPopup(
                        width: 300,
                        options: options,
                        onSelect: _applySavedCredentials,
                      );
                    },
                    fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted){
                      return TextFormField(
                        controller: controller,
                        focusNode: focusNode,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        keyboardType: TextInputType.name,
                        onTap: () {
                          // Refresh credentials and re-trigger options when clicked again
                          _loadSavedCredentials();
                          _usernameController.notifyListeners();
                        },
                        decoration: const InputDecoration(
                          labelText: 'Username',
                          hintText: 'Nguyen Van A',
                          border: OutlineInputBorder(),
                        ),
                        validator: ((value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your username';
                          }
                          return null;
                        }),
                      );
                    },
                  ),
                ),
               const SizedBox(height: 16),
                SizedBox(
                  width: 300,
                  child: RawAutocomplete<String>(
                    textEditingController: _passwordController,
                    focusNode: _passwordFocusNode,
                    optionsViewBuilder: (context, onSelected, options) {
                      return _buildAutofillPopup(
                        width: 300,
                        options: options,
                        onSelect: _applySavedCredentials,
                      );
                    },
                    optionsBuilder: (TextEditingValue textEditingValue) {
                      if (_savedPassword == null) return const Iterable<String>.empty();
                      // Show masked dots in the popup so the password isn't exposed in plain text
                      if (textEditingValue.text.isEmpty ||
                          _savedPassword!.startsWith(textEditingValue.text)) {
                        return ['•••••••• (${_savedUsername ?? "Saved account"})'];
                      }
                      return const Iterable<String>.empty();
                    },
                    fieldViewBuilder:(context, controller, focusNode, onFieldSubmitted){
                    return TextFormField(
                        controller: _passwordController,
                        focusNode: focusNode,
                        obscureText: _obscurePassword,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        onTap: () {
                          _loadSavedCredentials();
                          _passwordController.notifyListeners();
                        },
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
                        ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },

                    ) ;},)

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
            ),),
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
    )
    );
  }
}