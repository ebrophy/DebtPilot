import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/models/card_account.dart';
import '../../core/utils/currency.dart';
import '../../shared/theme/app_colors.dart';
import '../../shared/widgets/empty_state.dart';
import 'providers/cards_provider.dart';
import 'widgets/card_tile.dart';

class CardListScreen extends ConsumerWidget {
  const CardListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardsAsync = ref.watch(cardsStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cards'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/cards/new'),
          ),
        ],
      ),
      body: cardsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (cards) {
          if (cards.isEmpty) {
            return EmptyState(
              icon: Icons.credit_card_off_outlined,
              title: 'No cards yet',
              subtitle: 'Add your credit cards to start optimizing your payoff.',
              action: ElevatedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('Add Card'),
                onPressed: () => context.push('/cards/new'),
              ),
            );
          }

          final totalDebt = cards.fold<int>(
            0, (sum, c) => sum + c.balanceCents,
          );

          return Column(
            children: [
              _TotalDebtBanner(totalDebt: totalDebt, cardCount: cards.length),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: cards.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final card = cards[index];
                    return CardTile(
                      card: card,
                      onTap: () => context.push('/cards/${card.id}'),
                      onDelete: () => _confirmDelete(context, ref, card),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/cards/new'),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    CardAccount card,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Card'),
        content: Text('Remove "${card.name}" from DebtPilot?'),
        actions: [
          TextButton(
            onPressed: () => ctx.pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => ctx.pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.danger),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(cardsRepositoryProvider).delete(card.id);
    }
  }
}

class _TotalDebtBanner extends StatelessWidget {
  const _TotalDebtBanner({
    required this.totalDebt,
    required this.cardCount,
  });

  final int totalDebt;
  final int cardCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Debt',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  Currency.format(totalDebt),
                  style: theme.textTheme.displayMedium?.copyWith(
                    color: AppColors.danger,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '$cardCount card${cardCount == 1 ? '' : 's'}',
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
