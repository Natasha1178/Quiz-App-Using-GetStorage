import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz_app_usinggetstorage/Controllers/Quiz_Controllers.dart';
class Quizpage extends StatelessWidget {
  Quizpage({Key? key}) : super(key: key);
  final QuizControllers controller = Get.put(QuizControllers());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios,color: Colors.white,),
        backgroundColor: Colors.orange,
        centerTitle: true,
        title: Text("Quiz App",style: TextStyle(color: Colors.white,
            fontSize: 20.0,letterSpacing: 2.0,
            fontWeight: FontWeight.bold),),),
      body:
      Obx(() {
        final question = controller.questions[controller.currentIndex.value];
        return Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            children: [
              Text(question.question,style: TextStyle(fontSize: 18.0),),
              SizedBox(height: 20,),
              ...List.generate(question.options.length, (index){
                return Card(
                  color: controller.selectedAns.value == index ? const Color.fromARGB(255, 238, 156, 89) : null,
                  margin: EdgeInsets.symmetric(horizontal: 7.0,vertical: 7.0),
                  elevation: 3.0,
                  child: ListTile(
                  hoverColor:Colors.orange,
                  onTap: controller.isAnswered.value
                  ? null 
                  : () => controller.choiceSelect(index),
                  title: Text(question.options[index]),
                   )
                );
              },
              ),
              SizedBox(height: 25,),
              // Obx(()=>
              //    ElevatedButton(
              //     style: ButtonStyle(
              //      backgroundColor:MaterialStateProperty.all (Colors.orange)
              //     ),
              //    onPressed: controller.isAnswered.value
              //    ? null
              //    : () => controller.choiceSelect(index),
              //    child: Text(controller.questions[controller.currentIndex.value].options[index]),
              //   ),
              // ),
            ],
          ),
        );
      }
    ),
    );
  }
}
