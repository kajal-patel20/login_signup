import 'package:flutter/material.dart';
import 'home.dart';

class Mylogin extends StatefulWidget {
  const Mylogin({super.key});

  @override
  MyloginState createState() => MyloginState();
}

class MyloginState extends State<Mylogin> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String emailError = '';
  String passwordError = '';
  

  bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  bool isValidPassword(String password) {
    if (password.length <= 8) return false;
    final hasCapital = password.contains(RegExp(r'[A-Z]'));
    final hasSpecial = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    return hasCapital && hasSpecial;
  }

  void validateAndLogin() {
    setState(() {
      emailError = '';
      passwordError = '';

      if (emailController.text.isEmpty) {
        emailError = 'Email is required';
      } else if (!isValidEmail(emailController.text)) {
        emailError = 'Please enter a valid email';
      }

      if (passwordController.text.isEmpty) {
        passwordError = 'Password is required';
      } else if (!isValidPassword(passwordController.text)) {
        passwordError =
            'Password must contain uppercase, special char, and be 8+ chars';
      }

      if (emailError.isEmpty && passwordError.isEmpty) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Login Successful'),
              content: Text('Welcome back!'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Home(email: emailController.text),
                      ),
                    );
                  },
                  child: Text('OK'),
                ),
              ],
            );
          },
        );
      }
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;
    final horizontalPadding = isTablet ? 50.0 : 35.0;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 186, 226, 231),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          height: screenSize.height,
          width: screenSize.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isTablet ? 450 : double.infinity,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: isTablet ? 40 : 30),
                child: Text(
                      'Welcome User!',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize:isTablet ? 30: 28,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                  ),
              ),
                    TextField(
                      controller: emailController,
                      decoration: InputDecoration(
                        fillColor: Colors.grey.shade100,
                        filled: true,
                        hintText: 'Email',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            isTablet ? 15 : 10,
                          ),
                        ),
                        errorText: emailError.isEmpty ? null : emailError,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 12,
                        ),
                      ),
                    ),
                    SizedBox(height: isTablet ? 35 : 25),
                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        fillColor: Colors.grey.shade100,
                        filled: true,
                        hintText: 'Password',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            isTablet ? 15 : 10,
                          ),
                        ),
                        errorText: passwordError.isEmpty ? null : passwordError,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 12,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          print('Forgot Password Clicked');
                        },
                        child: Text(
                          'Forgot Password',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: isTablet ? 14 : 12,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  
                    if (passwordError.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(
                          passwordError,
                          style: TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      ),
                    SizedBox(height: isTablet ? 50 : 35),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Login',
                          style: TextStyle(
                            fontSize: isTablet ? 32 : 27,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        CircleAvatar(
                          radius: isTablet ? 40 : 30,
                          backgroundColor: Color(0xff4c505b),
                          child: IconButton(
                            color: Colors.white,
                            onPressed: validateAndLogin,
                            icon: Icon(
                              Icons.arrow_forward,
                              size: isTablet ? 28 : 24,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: isTablet ? 45 : 30),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, 'register');
                          },
                          child: Text(
                            "Don't have an account? Sign Up",
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                              fontSize: isTablet ? 18 : 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}
