import '../models/flashcard_model.dart';

class FlashcardService {
  FlashcardService._();

  static List<FlashcardModel> getFlashcards() {
    return const [
      FlashcardModel(
        id: 1,
        questionName: 'Two Sum',
        questionUrl: 'https://leetcode.com/problems/two-sum/',
        learningPoints: [
          'Use HashMap',
          'O(n) solution',
          'Store complement',
        ],
      ),
      FlashcardModel(
        id: 2,
        questionName: 'Binary Search',
        questionUrl: 'https://leetcode.com/problems/binary-search/',
        learningPoints: [
          'Mid calculation',
          'Binary Search Template',
          'Overflow safe',
        ],
      ),
    ];
  }
}