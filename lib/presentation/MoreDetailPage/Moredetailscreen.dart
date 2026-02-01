import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:interatice_quiz/Storage.dart';
import 'package:interatice_quiz/model/test.dart';
import 'package:interatice_quiz/presentation/MoreDetailPage/widget/MyListViewCard.dart';
import 'package:interatice_quiz/presentation/TestDonepage/TestDonePage.dart';
import 'package:lottie/lottie.dart';

class MoredetailScreen extends StatefulWidget {
  final String name;

  MoredetailScreen({super.key, required this.name});

  @override
  State<MoredetailScreen> createState() => _MoredetailScreenState();
}

class _MoredetailScreenState extends State<MoredetailScreen> {
  var storage = Storage().storage;
  List<Test> list_oftest = [];
  var timer = 20 ;
  Timer? _timer;

  

  @override
  void initState() {
    super.initState();
    sincrynization();
   
    startTimer();
  }

  Future<void> sincrynization() async {
    final data = await storage.getTest(widget.name);
    setState(() {
      list_oftest = data;
      timer = 20 * list_oftest.length;
    });
  }
  void startTimer() {
  _timer = Timer.periodic(Duration(seconds: 1), (timerObj) {
    if (timer > 0) {
      setState(() {
        timer--;
      });
    } else {
      timerObj.cancel();
    }
  });
}


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(5),
      child: Scaffold(
        backgroundColor: Color.fromRGBO(250, 249, 231, 1),
        body: Column(
          children: [
            Card(
              color: Color.fromRGBO(239, 235, 194, 1) , 
              elevation: 8,



              child: SizedBox(
                width: 150,
                height: 35,
                child: 
                Center(
                  child: 
                
              
              
              Row(

                children: [
                  Lottie.asset("assest/gifs/clock.json", height: 50, width: 50),
                
                  Text(
                      "${timer} sec",
                      style: GoogleFonts.luckiestGuy(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                  )
                ],
              ),
                )
              )
            ), 
            Expanded(
  child: Mylistviewcard(
    list_oftest: list_oftest,
    name: widget.name,
  ),
),

            // Mylistviewcard(list_oftest: list_oftest ,name:  widget.name,),
    
          ]
          ,
        ),
      ),
    );
  }
}
