import 'package:flutter/material.dart';
import 'package:loginscreen/widgets/custom_input_field.dart';
import 'package:loginscreen/widgets/login_button.dart';
import 'package:loginscreen/widgets/social_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SizedBox.expand(
              child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              "assets/images/photo.png",
              height: 250,
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints:
                        BoxConstraints(minHeight: constraints.maxHeight),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 200),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Card(
                            margin: const EdgeInsets.symmetric(horizontal: 24),
                            elevation: 8,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(24.0),
                              child: Column(
                                children: [
                                  const Text(
                                    "Log in",
                                    style: TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const CustomInputField(
                                      label: 'Email', isPassword: false),
                                  const SizedBox(height: 12),
                                  const CustomInputField(
                                      label: 'Password', isPassword: true),
                                  const SizedBox(height: 12),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: () {},
                                      child: const Text("Forgot password?"),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  LoginButton(
                                    //label: "Login",
                                    onPressed: () {},
                                  ),
                                  const SizedBox(height: 20),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text("Don't have an account? "),
                              Text(
                                "Sign Up",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.teal,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Row(
                            children: const [
                              Expanded(child: Divider(thickness: 1)),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text("Or login with"),
                              ),
                              Expanded(child: Divider(thickness: 1)),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(
                                  child: SocialButton(
                                    onPressed: () {},
                                    label: 'Google',
                                    backgroundColor: Colors.white,
                                    textColor: Colors.black87,
                                    icon: Icons.g_translate,
                                    //platform: '',
                                  ),
                                ),
                                SizedBox(width: 16),
                                Expanded(
                                  child: SocialButton(
                                    onPressed: () {},
                                    label: 'Facebook',
                                    backgroundColor: Colors.white,
                                    textColor: Colors.black87,
                                    icon: Icons.facebook,
                                    //platform: '',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ))),
    );
  }
}
