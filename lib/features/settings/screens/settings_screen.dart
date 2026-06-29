import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/providers/theme_provider.dart';
import '../widgets/settings_tile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            SettingsTile(
              icon: Icons.dark_mode_outlined,
              title: "Dark Mode",
              subtitle: "Switch between Light and Dark theme",
              trailing: Switch(
                value: themeProvider.isDark,
                onChanged: themeProvider.toggleTheme,
              ),
            ),

            const SizedBox(height: 12),

            SettingsTile(
              icon: Icons.sync,
              title: "Sync Now",
              subtitle: "Last synced: Today • 10:25 AM",
              onTap: () {
                // TODO:
                // SyncService.sync();
              },
            ),

            const SizedBox(height: 12),

            SettingsTile(
              icon: Icons.logout_rounded,
              title: "Logout",
              subtitle: "Sign out from FlashCode",
              onTap: () async {
                // TODO:
                // ConfirmationDialog
                // AuthService.logout();
              },
            ),

            const SizedBox(height: 12),

            const SettingsTile(
              icon: Icons.info_outline,
              title: "Version",
              subtitle: "1.0.0",
            ),
          ],
        ),
      ),
    );
  }
}