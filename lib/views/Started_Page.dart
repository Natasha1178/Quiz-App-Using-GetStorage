import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:quiz_app_usinggetstorage/views/QuizPage.dart";
class StartedPage extends StatelessWidget {
  const StartedPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.limeAccent[100],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [  
           Image(image: AssetImage("assets/picx.png")),
            Text(
              "Let's Start the Quiz!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.orange),
                foregroundColor: WidgetStatePropertyAll(Colors.white),
              ),
              onPressed: () {
                Get.to(() => Quizpage()); // Navigate to quiz screen
              },
              child: Text('Start Quiz',style: TextStyle(fontSize: 16,),),
            ),
          ],
        ),
      ),
    );
  }
}
