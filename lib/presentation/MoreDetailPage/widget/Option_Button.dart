import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OptionButton extends StatefulWidget {
  OptionButton({
    super.key,
    required this.correct_ans,
    required this.list_of_answers,
    required this.optionnumber,
    required this.selectedOption , 
    required this.onTap
  });
  final int optionnumber;
  final Function(int) onTap;
  final int? selectedOption;

  final int correct_ans;
  final List<String> list_of_answers;

  Color colors = Colors.transparent;

  @override
  State<OptionButton> createState() => _OptionButtonState();
}

class _OptionButtonState extends State<OptionButton> {
  var is_clicked = false;
  Color colors = Colors.transparent;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: getButtonColor(),
        shadowColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(15),
        ),
      ),
      onPressed: () => widget.onTap(widget.optionnumber) ,      
      child: SizedBox(
        height: 60,
        child: Padding(
          child: Center(
            child: Text(
              "${widget.list_of_answers[widget.optionnumber]}",
              style: GoogleFonts.luckiestGuy(color: Colors.black, fontSize: 16),
            ),
          ),
          padding: EdgeInsetsGeometry.all(5),
        ),
      ),
    );
  }
  Color getButtonColor() {
  if (widget.selectedOption == null) {
    return Colors.transparent;
  }

  // Если выбрали правильно
  if (widget.selectedOption == widget.correct_ans) {
    return widget.optionnumber == widget.correct_ans
        ? Colors.greenAccent
        : Colors.transparent;
  }

  // Если выбрали неправильно
  if (widget.optionnumber == widget.selectedOption) {
    return Colors.redAccent;
  }

  if (widget.optionnumber == widget.correct_ans) {
    return Colors.greenAccent;
  }

  return Colors.transparent;
}



  
}




// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class Option_Button extends StatelessWidget {
//    Option_Button({
//     super.key,
//     required this.correct_ans,
//     required this.list_of_answers,
//     required this.optionnumber
//   });
//   final int optionnumber;


//   final int correct_ans;
//   final List<String> list_of_answers;


//   Color colors = Colors.transparent;

//   @override
//   Widget build(BuildContext context) {
//     return OutlinedButton(
    
//       style: OutlinedButton.styleFrom(
//         backgroundColor: colors , 
//         shadowColor: Colors.black ,
//         shape:RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15))
        
//       ),
//       onPressed: () {
//         if(correct_ans == optionnumber){
//           colors = Colors.greenAccent;
//         }
//         else{
//           colors = Colors.redAccent;
//         }
//       },
//       child: 
        
//         SizedBox(
//           height: 60,
//           child: Padding(
//             child: Center(
//               child: Text(
//                 "${list_of_answers[optionnumber]}",
//                 style: GoogleFonts.luckiestGuy(
//                   color: Colors.black  , 
//                   fontSize: 16,
//                 ),
//               ),
//             ),
//             padding: EdgeInsetsGeometry.all(5),
//           ),
//         ),
    
//       );
    
//   }
// }
