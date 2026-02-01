import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:interatice_quiz/Storage.dart';
import 'package:interatice_quiz/presentation/mainpage/HomePage/widget/MyCard.dart';
import 'package:interatice_quiz/storage/shared_pref.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  late SharedPref storages;

  List<String> list = [];
  List<Color> list_of_color =[
    Colors.redAccent , 
    Colors.purpleAccent , 
    Colors.orangeAccent , 
    Colors.greenAccent , 
    Colors.blueAccent ,
  ];


  @override
  void initState() {
    super.initState();

    storages = Storage().storage;

    loadQuizzes();
  }

  Future<void> loadQuizzes() async {
    final data = await storages.get_Name_quiz();
    setState(() {
      list = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          
          Align(
            child:           
            Text("Make your own quiz" , 
            style: GoogleFonts.luckiestGuy(
              color: Colors.deepPurpleAccent ,
              fontSize: 35 , 
            ),
            textAlign:TextAlign.left,
          ) ,


            alignment: Alignment.topLeft,
          )   , 

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: (list.length / 2 ).ceil(),
           

            itemBuilder: (context, index) {
            final first = list[index *2];
            final second = index *2   + 1;
           
            final firstColor =
list_of_color[(index *2) % list_of_color.length];


final secondColor =
list_of_color[second % list_of_color.length];


              return Row(
                children: [
                  MyCard(name:first , color:firstColor),
                  if(second < list.length)
                      MyCard(name: list[second] , color:secondColor,)           
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

