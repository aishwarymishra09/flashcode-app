class FlashcardModel {
  final int id;

  final String questionName;
  
  final String questionUrl;

  final List<String> learningPoints;

  const FlashcardModel({
    required this.id,
    required this.questionName,
    required this.questionUrl,
    required this.learningPoints,
  });
}
