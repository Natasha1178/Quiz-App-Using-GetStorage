import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz_app_usinggetstorage/Controllers/Quiz_Controllers.dart';
import 'package:quiz_app_usinggetstorage/views/Started_Page.dart';
class ScoreScreen extends StatelessWidget {
   ScoreScreen({Key? key}) : super(key: key);
  final QuizControllers controllers = Get.put(QuizControllers());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.limeAccent[100],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_box,size: 70,color: Colors.teal,),
            SizedBox(height: 30,),
            Container(
              child: Text("Quiz Completed!",style: TextStyle(fontSize: 32.0,color: Colors.orange,
              fontWeight: FontWeight.bold),),
            ),
            Text("Your Score is  ${controllers.score.value}",style: TextStyle(fontSize: 22,
              color: Colors.black
            ),),
            SizedBox(height: 30,),
            InkWell(
              onTap: (){
                Get.to(() => StartedPage());
              },
              child: Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.orange,
                ),
                child: Icon(Icons.restart_alt,color: Colors.white,size: 30.0,),),
            ),

            

          ],
        ),
      ),
      
    );
  }
}
