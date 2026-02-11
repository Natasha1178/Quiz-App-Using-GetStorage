import 'package:get/get.dart';
import '../Services/Storage_Services.dart';
import '../models/Quiz_Questions.dart';
import '../views/score_screen.dart';

class QuizControllers extends GetxController{
  final questions = <QuizQuestions>[
    QuizQuestions(
      id:1,
      question: '1.What language is Flutter primarily written in?',
      options: ['Dart', 'Kotlin', 'Java', 'Swift'],
      correctAns: 0,
    ),
    QuizQuestions(
      id:2,
      question: '2.Which company developed Flutter?',
      options: ['Facebook', 'Microsoft', 'Google', 'Adobe'],
      correctAns: 2,
    ),
    QuizQuestions(
      id:3,
      question: '3.Which widget is used for layout in a column?',
      options: ['Row', 'Container', 'Column', 'Stack'],
      correctAns: 2,
    ),
    QuizQuestions(
      id: 4,
      question: '4.What does `setState()` do in Flutter?',
      options: ['Stops the app', 'Saves data', 'Rebuilds the widget', 'Fetches from API'],
      correctAns: 2,
    ),
    QuizQuestions(
      id:5,
      question: '5.What is the default function that runs a Flutter app?',
      options: ['main()', 'start()', 'run()', 'flutter()'],
      correctAns: 0,
    ),
    QuizQuestions(
      id: 6,
      question: '6.Which widget helps scroll content?',
      options: ['Container', 'ListView', 'Row', 'SizedBox'],
      correctAns: 1,
    ),
    QuizQuestions(
      id: 6,
      question: '7.How do you declare a constant in Dart?',
      options: ['final', 'let', 'const', 'var'],
      correctAns: 2,
    ),
    QuizQuestions(
      id: 7,
      question: '8.Which state management library is not for Flutter?',
      options: ['GetX', 'Bloc', 'Redux', 'Express'],
      correctAns: 3,
    ),
    QuizQuestions(
      id: 8,
      question: '9.What does `hot reload` do?',
      options: ['Restarts device', 'Loses all data', 'Applies code changes instantly', 'Closes the app'],
      correctAns: 2,
    ),
    QuizQuestions(
      id: 9,
      question: '10.Which keyword is used to create a class in Dart?',
      options: ['define', 'function', 'class', 'structure'],
      correctAns: 2,
    ),
  ].obs;
 var currentIndex = 0.obs;
 var isAnswered = false.obs;
 var  selectedAns = (-1).obs;
 var score = 0.obs;

 void nextQuestion() {
   if (selectedAns.value == questions[currentIndex.value].correctAns) {
     score.value++;

   }
   //selectedAns.value = - 1;

   if (currentIndex.value < questions.length - 1) {
     currentIndex++;
   } else {
     StorageServices.saveScore(score.value);
     Get.to(() => ScoreScreen());
   }
 }

   void choiceSelect(int index) {

  if (isAnswered.value) return;   

  isAnswered.value = true;

  // Check answer
  if (index == questions[currentIndex.value].correctAns) {
    score.value++;
  }

  // Direct next question after short delay
  Future.delayed(Duration(milliseconds: 500), () {

    if (currentIndex.value < questions.length - 1) {
      currentIndex.value++;
      isAnswered.value = false;   
    } else {
      StorageServices.saveScore(score.value);
      Get.to(() => ScoreScreen());
    }

  });
}
}