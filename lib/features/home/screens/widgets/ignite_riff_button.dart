import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/ad_service.dart';
import '../../../detail/screens/detail_screen.dart';
import '../../providers/home_providers.dart';

class IgniteRiffButton extends ConsumerWidget {
  const IgniteRiffButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: Colors.transparent,
          shape: const CircleBorder(),
          elevation: 8,
          shadowColor: AppColors.primary,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () async {
              final navigator = Navigator.of(context);
              final album = await ref.refresh(randomAlbumProvider.future);
              AdService.instance.registerRiffAndMaybeShow();
              navigator.push(
                MaterialPageRoute(builder: (_) => DetailScreen(album: album)),
              );
            },
            child: Image.asset(
              'assets/icons/app_icon.png',
              width: 180,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Riff'i Ateşle!",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
