import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:interatice_quiz/Storage.dart';
import 'package:interatice_quiz/presentation/mainpage/mainscreen.dart';
import 'package:interatice_quiz/storage/shared_pref.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  var _instance;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
    _controller.forward();

    initStorage();
    
  }

  Future<void> initStorage() async {
    
    await Storage().init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color.fromRGBO(250, 249, 231, 1),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assest/gifs/quiz_bump.json',
              controller: _controller,
              height: 500,
              width: 500,
            ),
            SizedBox(
              height: 50,
              width: MediaQuery.sizeOf(context).width * 0.9,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: Color.fromRGBO(241, 69, 90, 1),
                  elevation: 8,
                  shadowColor: Colors.black,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Mainscreen()),
                  );
                },
                child: Text(
                  "Get Start",
                  style: GoogleFonts.luckiestGuy(
                    fontSize: 48,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
