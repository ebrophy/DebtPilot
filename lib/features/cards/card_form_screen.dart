import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../core/models/card_account.dart';
import '../../core/models/promo_transaction.dart';
import '../../shared/widgets/currency_input.dart';
import '../../shared/widgets/date_picker_field.dart';
import '../../shared/widgets/percentage_input.dart';
import 'providers/cards_provider.dart';

class CardFormScreen extends ConsumerStatefulWidget {
  const CardFormScreen({super.key, this.cardId});

  final String? cardId;

  @override
  ConsumerState<CardFormScreen> createState() => _CardFormScreenState();
}

class _CardFormScreenState extends ConsumerState<CardFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _uuid = const Uuid();

  String _name = '';
  String? _lastFour;
  int _balanceCents = 0;
  double _apr = 0;
  int _minimumPaymentCents = 0;
  int _creditLimitCents = 0;
  int _statementCloseDay = 1;

  /// Live list of promo transaction drafts being edited.
  final List<_PromoTransactionDraft> _promoDrafts = [];

  CardAccount? _existingCard;
  bool _isLoading = false;
  // True while fetching an existing card — the form is not rendered until
  // loading completes so that initialValue props are set on first build.
  bool _isInitialLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.cardId != null) {
      _isInitialLoading = true;
      _loadExistingCard();
    }
  }

  Future<void> _loadExistingCard() async {
    final card = await ref.read(cardsRepositoryProvider).getById(widget.cardId!);
    if (!mounted) return;
    setState(() {
      _isInitialLoading = false;
      if (card != null) {
        _existingCard = card;
        _name = card.name;
        _lastFour = card.lastFourDigits;
        _balanceCents = card.balanceCents;
        _apr = card.apr;
        _minimumPaymentCents = card.minimumPaymentCents;
        _creditLimitCents = card.creditLimitCents;
        _statementCloseDay = card.statementCloseDay;
        _promoDrafts
          ..clear()
          ..addAll(card.promoTransactions.map(_PromoTransactionDraft.fromModel));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.cardId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Card' : 'Add Card'),
      ),
      body: _isInitialLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            _Section(
              title: 'Card Details',
              children: [
                TextFormField(
                  initialValue: _name,
                  decoration: const InputDecoration(labelText: 'Card Name'),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Required' : null,
                  onChanged: (v) => _name = v,
                  onSaved: (v) => _name = v ?? '',
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: _lastFour,
                  decoration: const InputDecoration(
                    labelText: 'Last 4 digits (optional)',
                    counterText: '',
                  ),
                  maxLength: 4,
                  keyboardType: TextInputType.number,
                  onChanged: (v) => _lastFour = v.isEmpty ? null : v,
                  onSaved: (v) => _lastFour = (v?.isEmpty ?? true) ? null : v,
                ),
                const SizedBox(height: 12),
                CurrencyInput(
                  label: 'Total Balance',
                  initialValueCents: _balanceCents,
                  onChanged: (v) => _balanceCents = v,
                ),
                const SizedBox(height: 12),
                PercentageInput(
                  label: 'Standard APR',
                  initialValue: _apr,
                  onChanged: (v) => _apr = v,
                ),
                const SizedBox(height: 12),
                CurrencyInput(
                  label: 'Minimum Payment',
                  initialValueCents: _minimumPaymentCents,
                  onChanged: (v) => _minimumPaymentCents = v,
                ),
                const SizedBox(height: 12),
                CurrencyInput(
                  label: 'Credit Limit',
                  initialValueCents: _creditLimitCents,
                  onChanged: (v) => _creditLimitCents = v,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: _statementCloseDay.toString(),
                  decoration: const InputDecoration(
                    labelText: 'Statement Close Day (1–28)',
                  ),
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    final n = int.tryParse(v ?? '');
                    if (n == null || n < 1 || n > 28) return 'Enter 1–28';
                    return null;
                  },
                  onChanged: (v) =>
                      _statementCloseDay = int.tryParse(v) ?? _statementCloseDay,
                  onSaved: (v) =>
                      _statementCloseDay = int.tryParse(v ?? '') ?? 1,
                ),
              ],
            ),
            const SizedBox(height: 24),
            _PromoTransactionsSection(
              drafts: _promoDrafts,
              onAdd: () => setState(() {
                _promoDrafts.add(_PromoTransactionDraft(id: _uuid.v4()));
              }),
              onRemove: (index) =>
                  setState(() => _promoDrafts.removeAt(index)),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _isLoading ? null : _save,
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(isEdit ? 'Save Changes' : 'Add Card'),
            ),
            const SizedBox(height: 16),
          ],
        ),
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    _formKey.currentState?.save();

    // Validate promo transactions
    final promoTransactions = <PromoTransaction>[];
    var totalPromoBalance = 0;
    for (final draft in _promoDrafts) {
      if (!draft.isComplete) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Fill in all fields for each promo purchase, or remove incomplete ones.',
            ),
          ),
        );
        return;
      }
      promoTransactions.add(draft.toModel());
      totalPromoBalance += draft.balanceCents;
    }

    if (totalPromoBalance > _balanceCents) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Promo balances cannot exceed the total card balance.',
          ),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      final repo = ref.read(cardsRepositoryProvider);
      if (_existingCard != null) {
        await repo.update(_existingCard!.copyWith(
          name: _name,
          lastFourDigits: _lastFour,
          balanceCents: _balanceCents,
          apr: _apr,
          minimumPaymentCents: _minimumPaymentCents,
          creditLimitCents: _creditLimitCents,
          statementCloseDay: _statementCloseDay,
          promoTransactions: promoTransactions,
        ));
      } else {
        await repo.create(
          name: _name,
          lastFourDigits: _lastFour,
          balanceCents: _balanceCents,
          apr: _apr,
          minimumPaymentCents: _minimumPaymentCents,
          creditLimitCents: _creditLimitCents,
          promoTransactions: promoTransactions,
          statementCloseDay: _statementCloseDay,
        );
      }
      if (mounted) context.pop();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}

// ---------------------------------------------------------------------------
// Promo transactions section widget

class _PromoTransactionsSection extends StatelessWidget {
  const _PromoTransactionsSection({
    required this.drafts,
    required this.onAdd,
    required this.onRemove,
    required this.onChanged,
  });

  final List<_PromoTransactionDraft> drafts;
  final VoidCallback onAdd;
  final void Function(int index) onRemove;
  final void Function(_PromoTransactionDraft draft) onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Promo Purchases',
              style: theme.textTheme.headlineMedium?.copyWith(fontSize: 16),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add'),
            ),
          ],
        ),
        if (drafts.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'No promo purchases. Tap Add to track a 0% offer.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          )
        else
          ...drafts.asMap().entries.map((entry) {
            final i = entry.key;
            final draft = entry.value;
            return _PromoTransactionCard(
              draft: draft,
              index: i,
              onRemove: () => onRemove(i),
              onChanged: onChanged,
            );
          }),
      ],
    );
  }
}

class _PromoTransactionCard extends StatelessWidget {
  const _PromoTransactionCard({
    required this.draft,
    required this.index,
    required this.onRemove,
    required this.onChanged,
  });

  final _PromoTransactionDraft draft;
  final int index;
  final VoidCallback onRemove;
  final void Function(_PromoTransactionDraft) onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(top: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Promo #${index + 1}',
                  style: theme.textTheme.titleSmall,
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close, size: 18),
                  tooltip: 'Remove',
                  onPressed: onRemove,
                ),
              ],
            ),
            TextFormField(
              initialValue: draft.label,
              decoration: const InputDecoration(
                labelText: 'Label (optional)',
                hintText: 'e.g. "MacBook", "Holiday shopping"',
              ),
              onChanged: (v) {
                draft.label = v.isEmpty ? null : v;
                onChanged(draft);
              },
            ),
            const SizedBox(height: 12),
            CurrencyInput(
              label: 'Promo Balance',
              initialValueCents: draft.balanceCents,
              onChanged: (v) {
                draft.balanceCents = v;
                onChanged(draft);
              },
            ),
            const SizedBox(height: 12),
            PercentageInput(
              label: 'Promo APR',
              initialValue: draft.promoApr,
              hint: '0.00',
              onChanged: (v) {
                draft.promoApr = v;
                onChanged(draft);
              },
            ),
            const SizedBox(height: 12),
            DatePickerField(
              label: 'Promo Expires',
              value: draft.expiresAt,
              onChanged: (d) {
                draft.expiresAt = d;
                onChanged(draft);
              },
              firstDate: DateTime.now(),
            ),
            const SizedBox(height: 12),
            PercentageInput(
              label: 'Post-Promo APR',
              initialValue: draft.postPromoApr,
              hint: 'Rate after promo ends',
              onChanged: (v) {
                draft.postPromoApr = v;
                onChanged(draft);
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Mutable draft model for in-progress form state

class _PromoTransactionDraft {
  _PromoTransactionDraft({
    required this.id,
    this.label,
    this.balanceCents = 0,
    this.promoApr = 0.0,
    this.expiresAt,
    this.postPromoApr = 0.0,
  });

  factory _PromoTransactionDraft.fromModel(PromoTransaction t) =>
      _PromoTransactionDraft(
        id: t.id,
        label: t.label,
        balanceCents: t.balanceCents,
        promoApr: t.promoApr,
        expiresAt: t.expiresAt,
        postPromoApr: t.postPromoApr,
      );

  final String id;
  String? label;
  int balanceCents;
  double promoApr;
  DateTime? expiresAt;
  double postPromoApr;

  bool get isComplete => expiresAt != null && balanceCents > 0;

  PromoTransaction toModel() => PromoTransaction(
        id: id,
        balanceCents: balanceCents,
        promoApr: promoApr,
        expiresAt: expiresAt!,
        postPromoApr: postPromoApr,
        label: label,
      );
}

// ---------------------------------------------------------------------------

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.children,
    this.trailing,
  });

  final String title;
  final List<Widget> children;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              title,
              style: theme.textTheme.headlineMedium?.copyWith(fontSize: 16),
            ),
            const Spacer(),
            if (trailing != null) trailing!,
          ],
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }
}
