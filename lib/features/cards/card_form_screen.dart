import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/models/card_account.dart';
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

  String _name = '';
  String? _lastFour;
  int _balanceCents = 0;
  double _apr = 0;
  int _minimumPaymentCents = 0;
  int _creditLimitCents = 0;
  int _statementCloseDay = 1;

  // Promo fields
  bool _hasPromo = false;
  double _promoApr = 0;
  DateTime? _promoExpiresAt;
  double _postPromoApr = 0;

  CardAccount? _existingCard;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.cardId != null) {
      _loadExistingCard();
    }
  }

  Future<void> _loadExistingCard() async {
    final card = await ref.read(cardsRepositoryProvider).getById(widget.cardId!);
    if (card != null && mounted) {
      setState(() {
        _existingCard = card;
        _name = card.name;
        _lastFour = card.lastFourDigits;
        _balanceCents = card.balanceCents;
        _apr = card.apr;
        _minimumPaymentCents = card.minimumPaymentCents;
        _creditLimitCents = card.creditLimitCents;
        _statementCloseDay = card.statementCloseDay;
        _hasPromo = card.hasPromo;
        _promoApr = card.promoApr ?? 0;
        _promoExpiresAt = card.promoExpiresAt;
        _postPromoApr = card.postPromoApr ?? 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.cardId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Card' : 'Add Card'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _Section(
              title: 'Card Details',
              children: [
                TextFormField(
                  initialValue: _name,
                  decoration: const InputDecoration(labelText: 'Card Name'),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Required' : null,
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
                  onSaved: (v) => _lastFour = (v?.isEmpty ?? true) ? null : v,
                ),
                const SizedBox(height: 12),
                CurrencyInput(
                  label: 'Current Balance',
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
                  onSaved: (v) => _statementCloseDay = int.tryParse(v ?? '') ?? 1,
                ),
              ],
            ),
            const SizedBox(height: 24),
            _Section(
              title: 'Promotional Rate',
              trailing: Switch(
                value: _hasPromo,
                onChanged: (v) => setState(() => _hasPromo = v),
              ),
              children: [
                if (_hasPromo) ...[
                  PercentageInput(
                    label: 'Promo APR',
                    initialValue: _promoApr,
                    hint: '0.00 (usually 0%)',
                    onChanged: (v) => _promoApr = v,
                  ),
                  const SizedBox(height: 12),
                  DatePickerField(
                    label: 'Promo Expires',
                    value: _promoExpiresAt,
                    onChanged: (d) => setState(() => _promoExpiresAt = d),
                    firstDate: DateTime.now(),
                  ),
                  const SizedBox(height: 12),
                  PercentageInput(
                    label: 'Post-Promo APR',
                    initialValue: _postPromoApr,
                    hint: 'Rate after promo ends',
                    onChanged: (v) => _postPromoApr = v,
                  ),
                ],
              ],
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
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    _formKey.currentState?.save();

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
          promoApr: _hasPromo ? _promoApr : null,
          promoExpiresAt: _hasPromo ? _promoExpiresAt : null,
          postPromoApr: _hasPromo ? _postPromoApr : null,
        ));
      } else {
        await repo.create(
          name: _name,
          lastFourDigits: _lastFour,
          balanceCents: _balanceCents,
          apr: _apr,
          minimumPaymentCents: _minimumPaymentCents,
          creditLimitCents: _creditLimitCents,
          promoApr: _hasPromo ? _promoApr : null,
          promoExpiresAt: _hasPromo ? _promoExpiresAt : null,
          postPromoApr: _hasPromo ? _postPromoApr : null,
          statementCloseDay: _statementCloseDay,
        );
      }
      if (mounted) context.pop();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}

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
