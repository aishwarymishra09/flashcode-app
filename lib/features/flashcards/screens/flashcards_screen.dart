import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/loading_widget.dart';
import '../models/flashcard_model.dart';
import '../repository/flashcard_repository.dart';
import '../widgets/flashcard_widget.dart';

class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen>
    with AutomaticKeepAliveClientMixin {
  final CardSwiperController controller = CardSwiperController();

  List<FlashcardModel> cards = [];

  bool isLoading = true;
  int currentCard = 1;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _loadFlashcards();
  }

  Future<void> _loadFlashcards() async {
    setState(() {
      isLoading = true;
    });

    final data = await FlashcardRepository.getFlashcards();

    if (!mounted) return;

    setState(() {
      cards = data;
      isLoading = false;
      currentCard = cards.isEmpty ? 0 : 1;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (isLoading) {
      return const Scaffold(
        body: LoadingWidget(
          message: "Loading flashcards...",
        ),
      );
    }

    if (cards.isEmpty) {
      return const Scaffold(
        body: EmptyState(
          icon: Icons.style_outlined,
          title: "No Flashcards",
          subtitle: "Sync to download today's flashcards.",
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadFlashcards,
          child: ListView(
            key: const PageStorageKey('flashcards_page'),
            padding: const EdgeInsets.only(top: 18),
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              Center(
                child: Text(
                  "Flashcards",
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),

              const SizedBox(height: 10),

              Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Text(
                    "Card $currentCard of ${cards.length}",
                    key: ValueKey(currentCard),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                height: MediaQuery.of(context).size.height * .72,
                child: CardSwiper(
                  controller: controller,
                  cardsCount: cards.length,
                  numberOfCardsDisplayed: 2,
                  backCardOffset: const Offset(0, 28),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: 8,
                  ),
                  scale: .94,
                  allowedSwipeDirection:
                      AllowedSwipeDirection.symmetric(
                    horizontal: true,
                    vertical: false,
                  ),
                  onSwipe: (
                    previousIndex,
                    currentIndex,
                    direction,
                  ) {
                    setState(() {
                      currentCard =
                          (currentIndex ?? cards.length - 1) + 1;
                    });

                    if (previousIndex >= cards.length - 3) {
                      // TODO:
                      // SyncService.loadMoreFlashcards();
                    }

                    return true;
                  },
                  cardBuilder: (
                    context,
                    index,
                    horizontalOffset,
                    verticalOffset,
                  ) {
                    return FlashcardWidget(
                      flashcard: cards[index],
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}