import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/banner_ad_widget.dart';
import '../../favorites/screens/favorites_screen.dart';
import 'widgets/genre_filter_bar.dart';
import 'widgets/ignite_riff_button.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                const Expanded(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GenreFilterBar(),
                          SizedBox(height: 40),
                          IgniteRiffButton(),
                        ],
                      ),
                    ),
                  ),
                ),
                const BannerAdWidget(),
              ],
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                icon: const Icon(Icons.library_music, color: AppColors.textPrimary),
                tooltip: 'Kitaplığım',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const FavoritesScreen()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
