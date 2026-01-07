import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login.dart';
import 'register.dart';

void main() {
  runApp(const Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.notoSerifTangutTextTheme()
        ),
      initialRoute: 'login',
      routes: {
        'login': (context) => Mylogin(),
        'register': (context) => MyRegister(),
      },
    );
  }
}
