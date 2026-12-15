
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {

  final TextEditingController _usernameController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  String _errorText = '';

  bool _obscurePassword = true;

  // Fungsi Sign In
  Future<void> _signIn() async {

    final SharedPreferences prefs =
        await SharedPreferences.getInstance();

    final String savedusername =
        prefs.getString('username') ?? '';

    final String savedpassword =
        prefs.getString('password') ?? '';

    final String enteredusername =
        _usernameController.text.trim();

    final String enteredpassword =
        _passwordController.text.trim();

    if (enteredusername == savedusername &&
        enteredpassword == savedpassword &&
        enteredusername.isNotEmpty) {

      setState(() {
        _errorText = '';
      });

      // Mengirim hasil true ke ProfileScreen
      Navigator.pop(context, true);

    } else {

      setState(() {
        _errorText = 'Username atau password salah!';
      });
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign In'),
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  // Username
                  TextFormField(
                    controller: _usernameController,

                    decoration: const InputDecoration(
                      labelText: "Nama Pengguna",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Password
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,

                    decoration: InputDecoration(
                      labelText: "Kata Sandi",

                      errorText: _errorText.isNotEmpty
                          ? _errorText
                          : null,

                      border: const OutlineInputBorder(),

                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword =
                                !_obscurePassword;
                          });
                        },

                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Tombol Sign In
                  ElevatedButton(
                    onPressed: _signIn,
                    child: const Text("Sign In"),
                  ),

                  const SizedBox(height: 10),

                  // Menu Sign Up
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/sign_up',
                      );
                    },

                    child: const Text(
                      "Belum Punya Akun? Daftar di sini",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
