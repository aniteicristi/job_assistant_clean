import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';

class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({required this.companyId, super.key});
  final String companyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = null ?? false;

    if (isFavorite) {
      return FilledButton(
        onPressed: () {},
        style: FilledButton.styleFrom(
          side: const BorderSide(color: Colors.black26),
          backgroundColor: Colors.amber,
          foregroundColor: Colors.white,
          visualDensity: VisualDensity.compact,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.sm,
            vertical: AppSizes.xxs,
          ),
        ),
        child: const Icon(Icons.star, size: AppSizes.md),
      );
    } else {
      return FilledButton(
        onPressed: () {},
        style: FilledButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Colors.white,
          visualDensity: VisualDensity.compact,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.sm,
            vertical: AppSizes.xs,
          ),
        ),
        child: const Text(
          'Add',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: AppSizes.base,
          ),
        ),
      );
    }
  }
}
