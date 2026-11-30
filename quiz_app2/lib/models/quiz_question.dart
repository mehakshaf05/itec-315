class QuizQuestion {
  const QuizQuestion(this.text, this.answers);

  final String text;
  final List<String> answers;

  // shuffle() changes the list it's called on, so we shuffle a COPY.
  // That keeps answers[0] as the correct answer for grading.
  List<String> getShuffledAnswers() {
    final shuffledList = List.of(answers); // copy
    shuffledList.shuffle(); // mix up the copy
    return shuffledList;
  }
}