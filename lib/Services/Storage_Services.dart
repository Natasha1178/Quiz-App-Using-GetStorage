import 'package:get_storage/get_storage.dart';
class StorageServices {
  static final quiz = GetStorage();

  static void saveScore(int score){
    quiz.write('last_Score',score);
  }

  static getScore(){
    return quiz.read('last_Score')??0;
  }


}