import '../models/flashcard_model.dart';
import '../services/flashcard_service.dart';

class FlashcardRepository {
  FlashcardRepository._();

  static Future<List<FlashcardModel>> getFlashcards() async {
    return FlashcardService.getFlashcards();
  }
}