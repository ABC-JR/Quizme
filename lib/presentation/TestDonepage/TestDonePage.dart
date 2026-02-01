import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:interatice_quiz/presentation/mainpage/mainscreen.dart';
import 'package:lottie/lottie.dart';

class Testdonepage extends StatefulWidget {
  Testdonepage({
    super.key,
    required this.name,
    required this.length,
    required this.correct_length,
  });

  final name;
  final length;
  final correct_length;

  @override
  State<Testdonepage> createState() => _TestdonepageState();
}

class _TestdonepageState extends State<Testdonepage>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 10),
    );
    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var name = widget.name;
    int length = widget.length;
    int correct_length = widget.correct_length;
    var is_ok = correct_length / length >= 0.75;


    var colorbt =Color.fromRGBO(255, 192, 74, 1);


    return SafeArea(
      child: Scaffold(
        backgroundColor: Color.fromRGBO(250, 249, 231, 1),
        body: Stack(
          children: [
            Image.asset("assest/photo/background.jpg" , 
                // height: double.infinity,
                // width: double.infinity,
                // scale: double.infinity,
            ) , 
            // Image.network("https://img.freepik.com/premium-vector/comic-cartoon-frame-background-design_530597-1865.jpg") ,
            //  SizedBox(
            //   height: double.infinity,
            //   width: double.infinity,
            //   child: Card(
            //     color: const Color.fromARGB(5, 0, 0, 0),
            //   ),
            // ) , 
           
 
            // Align(
            //   alignment: Alignment.center,
            //   child: Lottie.asset("assest/gifs/Shape_Motion.json"),
            // ) , 
            // Align(
            //   child: Lottie.asset("assest/gifs/Sparkles_Animation.json"),
            // ) , 
             Lottie.asset(
              "assest/gifs/Confetti.json",
              controller: controller,
              height: double.infinity,
              width: double.infinity,
            ),
             

           
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Card(
                    color: colorbt,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                    ),
                    child: SizedBox(
                      height: 50,
                      width: 100,

                      child: Row(
                        children: [
                          SizedBox(width: 35),

                          Text(
                            "${correct_length} / ${length}",
                            style: GoogleFonts.luckiestGuy(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    elevation: 8,
                  ),
                ),
                Lottie.asset(
                  is_ok
                      ? "assest/gifs/Happy_Dog.json"
                      : "assest/gifs/Angry_Dog.json",
                  height: 150,
                  width: 150,
                ),

                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: colorbt,
                    shadowColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                    ),
                  ),
                  icon: Icon(Icons.restore_sharp, color: Colors.white, size: 25),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Mainscreen()
                      ),
                    );
                  },
                  label: SizedBox(
                    height: 45,
                    width: 75,
                    child: Padding(
                      child: Center(
                        child: Text(
                          "Again",
                          style: GoogleFonts.luckiestGuy(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      padding: EdgeInsetsGeometry.all(5),
                    ),
                  ),
                ),
                SizedBox(height: 10,)

              ],
            ),
            

            
           
            // Lottie.asset(
            //   "assest/gifs/congrats.json",
            //   controller: controller,
            //   height: double.infinity,
            //   width: double.infinity,
            // ),
          ],
        ),
      ),
    );
  }
}
