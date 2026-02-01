import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:interatice_quiz/presentation/MoreDetailPage/Moredetailscreen.dart';

class MyCard extends StatelessWidget {
  const MyCard({super.key, required this.name, required this.color});

  final Color color;
  final String name;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context)=> MoredetailScreen(name: name) ));
      },
      child: Center(
        child: 
      
      Card(
        color: color,
        child: SizedBox(
          child: Padding(
            child: Center(
              child: Text(
                "${name}",
                style: GoogleFonts.luckiestGuy(
                  color: Color.fromRGBO(250, 249, 231, 1),
                  fontSize: 35,
                ),
              ),
            ),
            padding: EdgeInsetsGeometry.all(5),
          ),
          width: MediaQuery.of(context).size.width * 0.45,
          height: MediaQuery.of(context).size.width * 0.45,
        ),
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20.0),
        ),
      ),
      )
    );
  }
}
