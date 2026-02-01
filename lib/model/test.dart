class Test {
  final String question;
  final int correct_ans;
  List<String> answers;

  Test({
    required this.correct_ans,
    required this.question,
    required this.answers,
  });

  Map<String, dynamic> toJson() => {
    'question': question,
    'answers': answers,
    'correct_ans': correct_ans,
  };


  factory Test.fromJson(Map<String , dynamic> json){
    return Test(
      question: json['question'] , 
      answers: List<String>.from(json['answers']),
      correct_ans: json['correct_ans']
    );
  }


  
}
