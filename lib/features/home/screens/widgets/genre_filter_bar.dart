import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/genre_enum.dart';
import '../../providers/home_providers.dart';

class GenreFilterBar extends ConsumerWidget {
  const GenreFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedGenre = ref.watch(selectedGenreProvider);

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: Genre.values.map((genre) {
        final isSelected = selectedGenre == genre;
        return ChoiceChip(
          label: Text(genre.label),
          selected: isSelected,
          selectedColor: AppColors.primary,
          onSelected: (_) {
            ref.read(selectedGenreProvider.notifier).state =
                isSelected ? null : genre;
          },
        );
      }).toList(),
    );
  }
}
