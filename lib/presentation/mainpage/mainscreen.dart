import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:interatice_quiz/Storage.dart';
import 'package:interatice_quiz/model/test.dart';
import 'package:interatice_quiz/presentation/mainpage/HomePage/homescreen.dart';

class Mainscreen extends StatefulWidget {
  const Mainscreen({super.key});

  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  List<Test> list_of_tests = [];

  Map<int, int> list_of_true_answers = {};
  Map<int, String> list_of_questions = {};
  Map<int, List<String>> list_of_answers = {};

  var error_msg = "";

  var storage = Storage().storage;

  List<String> suggestion_list = [];

  var is_clicked_search = false;

  Future<void> loadQuizzes() async {
    final data = await storage.get_Name_quiz();
    setState(() {
      suggestion_list = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,

          title: is_clicked_search

              ? SearchAnchor(builder: (BuildContext context  , SearchController controller){
                 return SearchBar(
                  backgroundColor:WidgetStateProperty.all(Color.fromRGBO(250, 249, 231, 1)),

                  shape:  MaterialStatePropertyAll<OutlinedBorder>(RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15))),
                  controller: controller,
                  // onTap: (){
                  //   controller.openView();
                  // },
                  // onChanged: (value) {
                  //   controller.openView();
                  // },
                  leading: Icon(Icons.search),
                  hintText: "Calculus",
                  onSubmitted: (value) {
                    setState(() {
                      is_clicked_search = false;
                    });
                  },
                  // side: WidgetStateProperty.all(),
                );
              }, 
              suggestionsBuilder: (BuildContext context, SearchController controller){
                final filteredSuggestions = suggestion_list.where((item) =>item.toLowerCase().contains(controller.text.toLowerCase())).toList();


                return filteredSuggestions.map((item){
                  return ListTile(
                    title: Text(item),
                  );
                });
                
              }
              )
             
              : OutlinedButton.icon(
                onPressed: () {
                  setState(() {
                    is_clicked_search = true;
                  });
                },
                label: const Text('search ...'),
                icon: const Icon(Icons.search),
              ),

          actions: [
            OutlinedButton(
              onPressed: () {},
              child: const Icon(Icons.stacked_bar_chart_outlined),
            ),
          ],
        ),

        backgroundColor: Color.fromRGBO(250, 249, 231, 1),
        body: Homescreen(),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showAlertDialog();
          },

          child: Icon(Icons.add_circle_outline_rounded),
        ),
      ),
    );
  }

  void showAlertDialog() {
    var count_question = 1;
    var name_of_test = "";

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              //  backgroundColor: Colors.white.withOpacity(0.85),
              content: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      TextField(
                        decoration: InputDecoration(
                          hintText: "Topic",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onChanged: (value) {
                          name_of_test = value;
                        },
                      ),
                      ...List.generate(count_question, (index) {
                        list_of_answers.putIfAbsent(
                          index + 1,
                          () => ["", "", "", ""],
                        );
                        return Padding(
                          padding: const EdgeInsets.all(5),
                          child: Card(
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const SizedBox(height: 8),

                                  TextField(
                                    decoration: InputDecoration(
                                      hintText: "Question ${index + 1}",
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onChanged: (value) {
                                      list_of_questions[index + 1] = value;
                                    },
                                  ),

                                  const SizedBox(height: 12),

                                  Row(
                                    children: [
                                      Expanded(
                                        child: _optionField(
                                          1,
                                          index + 1,
                                          setStateDialog,
                                        ),
                                      ),

                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: _optionField(
                                          2,
                                          index + 1,
                                          setStateDialog,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 10),

                                  Row(
                                    children: [
                                      Expanded(
                                        child: _optionField(
                                          3,
                                          index + 1,
                                          setStateDialog,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: _optionField(
                                          4,
                                          index + 1,
                                          setStateDialog,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Center(child: Text("${error_msg}")),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              actions: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    OutlinedButton(
                      onPressed: () {
                        setStateDialog(() {
                          if (list_of_true_answers.containsKey(
                            count_question,
                          )) {
                            count_question++;
                            error_msg = "";
                          } else {
                            error_msg = "You need select right answer";
                          }
                        });
                      },
                      child: Icon(Icons.add),
                      style: OutlinedButton.styleFrom(
                        shape: CircleBorder(),
                        side: BorderSide(color: Colors.transparent),

                        backgroundColor: Color.fromRGBO(241, 69, 90, 1),
                        iconColor: Colors.white,
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        if (list_of_true_answers.containsKey(count_question)) {
                          list_of_questions.forEach((index, value) {
                            list_of_tests.add(
                              Test(
                                correct_ans: list_of_true_answers[index]!,
                                question: value,
                                answers: list_of_answers[index]!,
                              ),
                            );
                          });

                          storage.addTest(list_of_tests, name_of_test);
                          storage.addName_Quiz(name_of_test);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Mainscreen(),
                            ),
                          );
                        } else {
                          setStateDialog(() {
                            error_msg = "You need select right answer";
                          });
                        }
                      },
                      child: Icon(Icons.done),

                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.transparent),
                        shape: CircleBorder(),
                        backgroundColor: Color.fromRGBO(92, 241, 69, 1),
                        iconColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _optionField(
    int hint,
    int whichquestion,
    void Function(void Function()) setStateDialog,
  ) {
    bool isclicked = list_of_true_answers[whichquestion] == hint - 1;

    return Row(
      children: [
        GestureDetector(
          onTap: () {
            setStateDialog(() {
              list_of_true_answers[whichquestion] = hint  - 1;
            });
          },
          child: Icon(
            Icons.circle,
            color: isclicked ? Colors.green : Colors.grey,
          ),
        ),

        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: "Option ${hint}",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              focusColor: isclicked ? Colors.green : Colors.grey,
            ),
            onChanged: (value) {
              list_of_answers[whichquestion]![hint - 1] = value;
            },
          ),
        ),
      ],
    );
  }
}
