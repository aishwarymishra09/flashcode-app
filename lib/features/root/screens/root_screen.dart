import 'package:flutter/material.dart';

import '../../../core/storage/secure_storage.dart';
import '../../../core/widgets/loading_widget.dart';
import '../../flashcards/screens/flashcards_screen.dart';
import '../../home/screens/home_screen.dart';
import '../../home/widgets/home_bottom_nav.dart';
import '../../settings/screens/settings_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _currentIndex = 0;
  bool _isLoading = true;

  final PageStorageBucket _bucket = PageStorageBucket();

  late final List<Widget> _screens = [
    const HomeScreen(
      key: PageStorageKey('home_screen'),
    ),
    const FlashcardsScreen(
      key: PageStorageKey('flashcards_screen'),
    ),
    const SettingsScreen(
      key: PageStorageKey('settings_screen'),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadSelectedTab();
  }

  Future<void> _loadSelectedTab() async {
    final index = await SecureStorage.getSelectedTab();

    if (!mounted) return;

    setState(() {
      _currentIndex = index;
      _isLoading = false;
    });
  }

  Future<void> _changeTab(int index) async {
    if (index == _currentIndex) return;

    setState(() {
      _currentIndex = index;
    });

    await SecureStorage.saveSelectedTab(index);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: LoadingWidget(
          message: "Preparing your workspace...",
        ),
      );
    }

    return Scaffold(
      body: PageStorage(
        bucket: _bucket,
        child: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
      ),
      bottomNavigationBar: HomeBottomNav(
        currentIndex: _currentIndex,
        onTap: _changeTab,
      ),
    );
  }
}