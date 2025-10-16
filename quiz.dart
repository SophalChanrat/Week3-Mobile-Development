class Question {
  String title;
  List<String> choice;
  String goodChoice;
  
  Question(this.title, this.choice, this.goodChoice);
}

class Answer {
  String answerChoice;

  Answer(this.answerChoice);

  // Check correct answer
  bool isGoodAnswer(Question question) {
    return question.goodChoice == answerChoice;
  }
}

class Quiz {
  List<Question> questions;
  List<Answer> answers;

  Quiz(this.questions, this.answers);

  // Add answer of the question
  Quiz addAnswer(Answer answer) {
    answers.add(answer);
    return this;
  }

  // Calculate score
  int getScore(){
    int score = 0;
    for(int i = 0; i < answers.length; i++) {
      if(answers[i].isGoodAnswer(questions[i])) {
        score++;
      }
    }
    return score;
  }
}

void main() {
  var question1 = Question("How many legs does a dog have?", ["1", "2", "3", "4"], "4");
  var question2 = Question("What color is the sky?", ["blue", "green", "red", "yellow"], "blue");
  
  var quiz = Quiz([question1, question2], []);

  quiz.addAnswer(Answer("4"));
  quiz.addAnswer(Answer("red"));
  
  print("Question 1: ${question1.title}");
  print("Choices: ${question1.choice}");

  print("Question 2: ${question2.title}");
  print("Choices: ${question2.choice}");

  print("Question 1 correct answer: ${question1.goodChoice}");
  print("Question 2 correct answer: ${question2.goodChoice}");

  print("Your score is: ${quiz.getScore()}");
}