import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../core/localization/bloc/language_bloc.dart';
import '../../core/localization/l10n.dart';
import '../services/theme_service.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.1),
            ],
          ),
        ),
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.3),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.shopping_bag,
                      size: 32,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    L10n.getAppName(context),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'Your Shopping Companion',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Menu Items
            Expanded(
              child: BlocBuilder<LanguageBloc, LanguageState>(
                builder: (context, languageState) {
                  return ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      // Language Section
                      _buildSectionHeader(context, L10n.getLanguage(context), Icons.language),
                      const SizedBox(height: 8),
                      _buildLanguageOption(
                        context,
                        languageCode: 'en',
                        languageName: L10n.getEnglish(context),
                        nativeName: 'English',
                        isSelected: languageState is LanguageLoaded && languageState.currentLanguageCode == 'en',
                        onTap: () {
                          context.read<LanguageBloc>().add(ChangeLanguage('en'));
                          Navigator.pop(context);
                        },
                      ),
                      const SizedBox(height: 8),
                      _buildLanguageOption(
                        context,
                        languageCode: 'hi',
                        languageName: L10n.getHindi(context),
                        nativeName: 'हिंदी',
                        isSelected: languageState is LanguageLoaded && languageState.currentLanguageCode == 'hi',
                        onTap: () {
                          context.read<LanguageBloc>().add(ChangeLanguage('hi'));
                          Navigator.pop(context);
                        },
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Theme Section
                      _buildSectionHeader(context, L10n.getTheme(context), Icons.palette),
                      const SizedBox(height: 8),
                      _buildThemeOption(
                        context,
                        title: L10n.getLight(context),
                        icon: Icons.light_mode,
                        isSelected: context.watch<ThemeService>().isLightMode,
                        onTap: () {
                          context.read<ThemeService>().setThemeMode(ThemeMode.light);
                          Navigator.pop(context);
                        },
                      ),
                      const SizedBox(height: 8),
                      _buildThemeOption(
                        context,
                        title: L10n.getDark(context),
                        icon: Icons.dark_mode,
                        isSelected: context.watch<ThemeService>().isDarkMode,
                        onTap: () {
                          context.read<ThemeService>().setThemeMode(ThemeMode.dark);
                          Navigator.pop(context);
                        },
                      ),
                      const SizedBox(height: 8),
                      _buildThemeOption(
                        context,
                        title: L10n.getSystem(context),
                        icon: Icons.settings_system_daydream,
                        isSelected: context.watch<ThemeService>().isSystemMode,
                        onTap: () {
                          context.read<ThemeService>().setThemeMode(ThemeMode.system);
                          Navigator.pop(context);
                        },
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Navigation Section
                      _buildSectionHeader(context, 'Navigation', Icons.navigation),
                      const SizedBox(height: 8),
                      _buildMenuItem(
                        context,
                        title: L10n.getHomeTitle(context),
                        icon: Icons.home,
                        onTap: () {
                          context.go('/');
                          Navigator.pop(context);
                        },
                      ),
                      const SizedBox(height: 8),
                      _buildMenuItem(
                        context,
                        title: L10n.getCartTitle(context),
                        icon: Icons.shopping_cart,
                        onTap: () {
                          context.go('/cart');
                          Navigator.pop(context);
                        },
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // App Info Section
                      _buildSectionHeader(context, 'App Information', Icons.info),
                      const SizedBox(height: 8),
                      _buildInfoItem(
                        context,
                        title: 'App Version',
                        value: '1.0.0',
                        icon: Icons.apps,
                      ),
                      const SizedBox(height: 8),
                      _buildInfoItem(
                        context,
                        title: 'Developer',
                        value: 'Your Name',
                        icon: Icons.code,
                      ),
                    ],
                  );
                },
              ),
            ),
            
            // Footer
            Container(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Made with ❤️ for you',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          color: Theme.of(context).colorScheme.primary,
          size: 20,
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildLanguageOption(
    BuildContext context, {
    required String languageCode,
    required String languageName,
    required String nativeName,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primaryContainer
              : Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    languageName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? Theme.of(context).colorScheme.onPrimaryContainer
                          : Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    nativeName,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isSelected
                          ? Theme.of(context).colorScheme.onPrimaryContainer.withValues(alpha: 0.8)
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: Theme.of(context).colorScheme.primary,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeOption(
    BuildContext context, {
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primaryContainer
              : Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? Theme.of(context).colorScheme.onPrimaryContainer
                  : Theme.of(context).colorScheme.onSurfaceVariant,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: isSelected
                      ? Theme.of(context).colorScheme.onPrimaryContainer
                      : Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: Theme.of(context).colorScheme.primary,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: Theme.of(context).colorScheme.primary,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
} 