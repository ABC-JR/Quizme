import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:interatice_quiz/Storage.dart';
import 'package:interatice_quiz/model/test.dart';
import 'package:interatice_quiz/presentation/MoreDetailPage/widget/Option_Button.dart';
import 'package:interatice_quiz/presentation/TestDonepage/TestDonePage.dart';
import 'package:lottie/lottie.dart';

class Mylistviewcard extends StatefulWidget {
  const Mylistviewcard({super.key, required this.list_oftest , required this.name});

  final name;
  final List<Test> list_oftest;

  @override
  State<Mylistviewcard> createState() => _MylistviewcardState();
}

class _MylistviewcardState extends State<Mylistviewcard> {
  Map<int, int> selectedOptions = {};
  var storage =Storage().storage;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: widget.list_oftest.length,
            itemBuilder: (BuildContext context, int index) {
              var list_of_answers = widget.list_oftest[index].answers;
              var correct_ans = widget.list_oftest[index].correct_ans;

              return Column(
                children: [
                  Text(
                    "${index + 1} of ${widget.list_oftest.length}",
                    style: GoogleFonts.luckiestGuy(
                      color: Colors.black,
                      fontSize: 16,
                    ),
                  ),
                  Card(
                    margin: EdgeInsets.fromLTRB(5, 20, 5, 5),

                    color: Colors.white,
                    child: SizedBox(
                      child: Padding(
                        padding: EdgeInsetsGeometry.all(15),
                        child: Column(
                          children: [
                            Padding(
                              child: Center(
                                child: Text(
                                  "${widget.list_oftest[index].question}",
                                  style: GoogleFonts.luckiestGuy(
                                    color: Colors.black,
                                    fontSize: 35,
                                  ),
                                ),
                              ),
                              padding: EdgeInsetsGeometry.all(5),
                            ),

                            OptionButton(
                              correct_ans: correct_ans,
                              list_of_answers: list_of_answers,
                              optionnumber: 0,
                              onTap: (option) => onClick(index, option),
                              selectedOption: selectedOptions[index],
                            ),
                            SizedBox(height: 10),

                            OptionButton(
                              correct_ans: correct_ans,
                              list_of_answers: list_of_answers,
                              optionnumber: 1,
                              onTap: (option) => onClick(index, option),
                              selectedOption: selectedOptions[index],
                            ),
                            SizedBox(height: 10),
                            OptionButton(
                              correct_ans: correct_ans,
                              list_of_answers: list_of_answers,
                              optionnumber: 2,
                              onTap: (option) => onClick(index, option),
                              selectedOption: selectedOptions[index],
                            ),
                            SizedBox(height: 10),
                            OptionButton(
                              correct_ans: correct_ans,
                              list_of_answers: list_of_answers,
                              optionnumber: 3,
                              onTap: (option) => onClick(index, option),
                              selectedOption: selectedOptions[index],
                            ),
                          ],
                        ),
                      ),

                      width: MediaQuery.of(context).size.width * 0.7,
                    ),
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(20.0),
                    ),
                  ),
                ],
              );
            },
          ),
        ),

        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.greenAccent,
            shadowColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(15),
            ),
          ),
          icon: Icon(Icons.done, color: Colors.white, size: 25),

          onPressed: () {
            storage.addQuizScore(widget.name, "${getcorrectanswer()/widget.list_oftest.length}");
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Testdonepage(name: widget.name , 
                  correct_length: getcorrectanswer(),
                  length: widget.list_oftest.length,
                ),
              ),
            );
          },
          label: SizedBox(
            height: 45,
            width: 75,
            child: Padding(
              child: Center(
                child: Text(
                  "Done",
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


      ],
    );
  }

  void onClick(int questionIndex, int optionnumber) {
    if (selectedOptions.containsKey(questionIndex)) return;

    setState(() {
      selectedOptions[questionIndex] = optionnumber;
    });
  }
  int getcorrectanswer(){
    int counter = 0;

    selectedOptions.forEach((index , option){
      if(widget.list_oftest[index].correct_ans == option){
        counter++;
      }
    }
    );
    return counter;
  }
}
