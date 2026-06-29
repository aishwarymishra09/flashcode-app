import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/loading_widget.dart';
import '../models/task_model.dart';
import '../repository/task_repository.dart';
import '../widgets/section_header.dart';
import '../widgets/sync_button.dart';
import '../widgets/task_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<TaskModel> tasks = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    setState(() {
      isLoading = true;
    });

    try {
      final data = await TaskRepository.getTodayTasks();

      if (!mounted) return;

      setState(() {
        tasks = data;
        isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      AppSnackbar.error(
        context,
        "Unable to load today's tasks.",
      );
    }
  }

  Future<void> _syncTasks() async {
    try {
      // await SyncService.sync();

      await _loadTasks();

      if (!mounted) return;

      AppSnackbar.success(
        context,
        "Tasks refreshed successfully.",
      );
    } catch (_) {
      if (!mounted) return;

      AppSnackbar.error(
        context,
        "Sync failed. Please try again.",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FlashCode"),
      ),
      body: isLoading
          ? const LoadingWidget(
              message: "Loading today's tasks...",
            )
          : SafeArea(
              child: RefreshIndicator(
                onRefresh: _loadTasks,
                child: ListView(
                  key: const PageStorageKey('home_list'),
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  children: [
                    Text(
                      "Good Morning 👋",
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "Let's solve some problems today.",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),

                    const SizedBox(height: 32),

                    SectionHeader(
                      title: "Today's Tasks",
                      trailing: SyncButton(
                        onPressed: _syncTasks,
                      ),
                    ),

                    const SizedBox(height: 20),

                    if (tasks.isEmpty)
                      const EmptyState(
                        icon: Icons.task_alt_outlined,
                        title: "No Tasks Today",
                        subtitle:
                            "Sync to download today's coding tasks.",
                      )
                    else
                      ...tasks.map(
                        (task) => Padding(
                          padding:
                              const EdgeInsets.only(bottom: 16),
                          child: TaskCard(
                            task: task,
                            onTap: () {
                              // TODO:
                              // Open Task Details
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
      
    );
  }
}