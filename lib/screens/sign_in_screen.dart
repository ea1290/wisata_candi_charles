
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {

  // TODO 1: Inisialisasi state
  final TextEditingController _usernameController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  String _errorText = '';
  bool _obscurePassword = true;
  bool _isSignedIn = false;

  // TODO 2: Membuat method signIn
  void _signIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String savedusername = prefs.getString('username') ?? '';
    final String savedpassword = prefs.getString('password') ?? '';
    final String enteredusername = _usernameController.text.trim();
    final String enteredpassword = _passwordController.text.trim();
    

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

                  // Field username
                  TextFormField(
                    controller: _usernameController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: "Nama Pengguna",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Field password
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,

                    decoration: InputDecoration(
                      labelText: "Kata Sandi",
                      errorText:
                          _errorText.isNotEmpty ? _errorText : null,
                      border: const OutlineInputBorder(),

                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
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

                  // Link menuju halaman Sign Up
                  RichText(
                    text: TextSpan(
                      text: "Belum Punya Akun ? ",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.blueAccent,
                      ),

                      children: <TextSpan>[
                        TextSpan(
                          text: "Daftar di sini",

                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),

                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushNamed(
                                context,
                                '/sign_up',
                              );
                            },
                        ),
                      ],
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
