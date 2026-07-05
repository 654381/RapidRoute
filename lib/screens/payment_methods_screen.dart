import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../l10n/app_l10n.dart';
import '../models/payment_method_state.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cardNumberController = TextEditingController();
  final _cardHolderController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  final _upiIdController = TextEditingController();

  String _selectedType = 'card';
  bool _showAddForm = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    paymentMethodState.addListener(_onChanged);
    if (paymentMethodState.methods.isEmpty) {
      paymentMethodState.load();
    }
  }

  @override
  void dispose() {
    paymentMethodState.removeListener(_onChanged);
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _upiIdController.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  void _openAddForm(String type) {
    _cardNumberController.clear();
    _cardHolderController.clear();
    _expiryController.clear();
    _cvvController.clear();
    _upiIdController.clear();
    setState(() {
      _selectedType = type;
      _showAddForm = true;
    });
  }

  void _cancelForm() => setState(() => _showAddForm = false);

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    SavedPaymentMethod? result;
    if (_selectedType == 'card') {
      final raw = _cardNumberController.text.replaceAll(' ', '');
      final last4 = raw.length >= 4 ? raw.substring(raw.length - 4) : raw;
      result = await paymentMethodState.add(
        type: 'card',
        cardLast4: last4,
        cardHolder: _cardHolderController.text.trim(),
        cardExpiry: _expiryController.text.trim(),
      );
    } else {
      result = await paymentMethodState.add(
        type: 'upi',
        upiId: _upiIdController.text.trim(),
      );
    }
    setState(() => _isSaving = false);
    if (!mounted) return;
    if (result != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(AppL10n.current.paymentMethodSavedMsg),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ));
      setState(() => _showAddForm = false);
    }
  }

  Future<void> _delete(SavedPaymentMethod method) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove Payment Method'),
        content: Text('Remove ${method.shortLabel}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(AppL10n.current.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await paymentMethodState.remove(method.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = Theme.of(context).cardColor;
    final textColor = isDark ? Colors.white : AppColors.textPrimary;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          AppL10n.current.paymentMethods,
          style: AppTextStyles.heading4.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          if (!_showAddForm)
            TextButton.icon(
              onPressed: () => _openAddForm('card'),
              icon: const Icon(Icons.add, color: Colors.white, size: 20),
              label: const Text('Add', style: TextStyle(color: Colors.white)),
            ),
        ],
      ),
      body: paymentMethodState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : _showAddForm
              ? _buildAddForm(isDark, cardColor, textColor)
              : _buildMethodsList(isDark, cardColor, textColor),
    );
  }

  Widget _buildMethodsList(bool isDark, Color cardColor, Color textColor) {
    final cards = paymentMethodState.cards;
    final upis = paymentMethodState.upis;

    if (cards.isEmpty && upis.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.credit_card_off_outlined, size: 72, color: AppColors.textLight),
              const SizedBox(height: 16),
              Text(
                'No saved payment methods',
                style: AppTextStyles.heading4.copyWith(color: textColor),
              ),
              const SizedBox(height: 8),
              Text(
                'Add a card or UPI ID to pay faster at checkout.',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _openAddForm('card'),
                    icon: const Icon(Icons.credit_card, size: 18),
                    label: const Text('Add Card'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  OutlinedButton.icon(
                    onPressed: () => _openAddForm('upi'),
                    icon: const Icon(Icons.account_balance, size: 18),
                    label: const Text('Add UPI'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (cards.isNotEmpty) ...[
          _buildSectionHeader('Credit / Debit Cards', Icons.credit_card, textColor),
          const SizedBox(height: 10),
          ...cards.map((m) => _buildCardTile(m)),
          const SizedBox(height: 8),
          _buildAddMoreButton('Add another card', Icons.add_card, () => _openAddForm('card')),
          const SizedBox(height: 24),
        ],
        if (upis.isNotEmpty) ...[
          _buildSectionHeader('UPI IDs', Icons.account_balance, textColor),
          const SizedBox(height: 10),
          ...upis.map((m) => _buildUpiTile(m, isDark, textColor)),
          const SizedBox(height: 8),
          _buildAddMoreButton('Add another UPI ID', Icons.add, () => _openAddForm('upi')),
          const SizedBox(height: 8),
        ],
        if (cards.isEmpty) ...[
          const SizedBox(height: 4),
          _buildAddMoreButton('Add a card', Icons.credit_card, () => _openAddForm('card')),
          const SizedBox(height: 12),
        ],
        if (upis.isEmpty) ...[
          const SizedBox(height: 4),
          _buildAddMoreButton('Add a UPI ID', Icons.account_balance, () => _openAddForm('upi')),
        ],
      ],
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color textColor) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 18),
        const SizedBox(width: 8),
        Text(
          title,
          style: AppTextStyles.bodyLarge.copyWith(
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
        ),
      ],
    );
  }

  Widget _buildCardTile(SavedPaymentMethod m) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [Color(0xFF1A237E), Color(0xFF3949AB)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A237E).withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.credit_card, color: Colors.white70, size: 32),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '•••• •••• •••• ${m.cardLast4}',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: Colors.white,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (m.cardHolder.isNotEmpty)
                  Text(
                    m.cardHolder.toUpperCase(),
                    style: AppTextStyles.bodySmall.copyWith(color: Colors.white70),
                  ),
                if (m.cardExpiry.isNotEmpty)
                  Text(
                    'Expires ${m.cardExpiry}',
                    style: AppTextStyles.caption.copyWith(color: Colors.white60),
                  ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _delete(m),
            icon: const Icon(Icons.delete_outline, color: Colors.white70),
            tooltip: 'Remove',
          ),
        ],
      ),
    );
  }

  Widget _buildUpiTile(SavedPaymentMethod m, bool isDark, Color textColor) {
    final cardColor = Theme.of(context).cardColor;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.account_balance, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  m.upiId,
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'UPI ID',
                  style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => _delete(m),
            icon: Icon(Icons.delete_outline, color: Colors.red.shade400),
            tooltip: 'Remove',
          ),
        ],
      ),
    );
  }

  Widget _buildAddMoreButton(String label, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.4)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.primary, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddForm(bool isDark, Color cardColor, Color textColor) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: _buildTypeChip('card', 'Card', Icons.credit_card, cardColor)),
                const SizedBox(width: 12),
                Expanded(child: _buildTypeChip('upi', 'UPI', Icons.account_balance, cardColor)),
              ],
            ),
            const SizedBox(height: 20),
            if (_selectedType == 'card') ...[
              _buildCardPreview(),
              const SizedBox(height: 20),
              _buildField(
                controller: _cardNumberController,
                label: AppL10n.current.cardNumber,
                icon: Icons.credit_card,
                textColor: textColor,
                cardColor: cardColor,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(16),
                  _CardNumberFormatter(),
                ],
                onChanged: (_) => setState(() {}),
                validator: (v) {
                  if (v == null || v.replaceAll(' ', '').length < 16) {
                    return AppL10n.current.cardNumberError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              _buildField(
                controller: _cardHolderController,
                label: AppL10n.current.cardHolderName,
                icon: Icons.person_outline,
                textColor: textColor,
                cardColor: cardColor,
                textCapitalization: TextCapitalization.words,
                onChanged: (_) => setState(() {}),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return AppL10n.current.cardHolderNameError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildField(
                      controller: _expiryController,
                      label: 'MM/YY',
                      icon: Icons.calendar_today,
                      textColor: textColor,
                      cardColor: cardColor,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(4),
                        _ExpiryDateFormatter(),
                      ],
                      onChanged: (_) => setState(() {}),
                      validator: (v) {
                        if (v == null || v.length < 5) return AppL10n.current.expiryError;
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildField(
                      controller: _cvvController,
                      label: 'CVV',
                      icon: Icons.lock_outline,
                      textColor: textColor,
                      cardColor: cardColor,
                      keyboardType: TextInputType.number,
                      obscureText: true,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(3),
                      ],
                      validator: (v) {
                        if (v == null || v.length < 3) return AppL10n.current.cvvError;
                        return null;
                      },
                    ),
                  ),
                ],
              ),
            ],
            if (_selectedType == 'upi') ...[
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                ),
                child: Column(
                  children: [
                    Icon(Icons.account_balance, size: 48, color: AppColors.primary),
                    const SizedBox(height: 8),
                    Text(
                      AppL10n.current.enterUpiIdTitle,
                      style: AppTextStyles.heading4.copyWith(color: textColor),
                    ),
                    const SizedBox(height: 16),
                    _buildField(
                      controller: _upiIdController,
                      label: AppL10n.current.upiIdHint,
                      icon: Icons.alternate_email,
                      textColor: textColor,
                      cardColor: cardColor,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return AppL10n.current.upiIdError;
                        if (!v.contains('@')) return AppL10n.current.upiIdFormatError;
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isSaving ? null : _cancelForm,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: AppColors.textLight),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(
                      AppL10n.current.cancel,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: _isSaving ? null : _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: _isSaving
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : Text(AppL10n.current.savePaymentMethodBtn),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeChip(String type, String label, IconData icon, Color cardColor) {
    final isSelected = _selectedType == type;
    return GestureDetector(
      onTap: () => setState(() => _selectedType = type),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? AppColors.primary : AppColors.textSecondary, size: 24),
            const SizedBox(height: 6),
            Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardPreview() {
    return Container(
      width: double.infinity,
      height: 180,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A237E), Color(0xFF3949AB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A237E).withValues(alpha: 0.4),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.credit_card, color: Colors.white70, size: 30),
              Text('VISA',
                  style: AppTextStyles.heading3.copyWith(color: Colors.white, letterSpacing: 2)),
            ],
          ),
          Text(
            _cardNumberController.text.isEmpty
                ? '•••• •••• •••• ••••'
                : _formatCardPreview(_cardNumberController.text),
            style: AppTextStyles.heading4.copyWith(color: Colors.white, letterSpacing: 3),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('CARD HOLDER',
                      style: AppTextStyles.caption.copyWith(color: Colors.white54, fontSize: 10)),
                  Text(
                    _cardHolderController.text.isEmpty
                        ? 'YOUR NAME'
                        : _cardHolderController.text.toUpperCase(),
                    style: AppTextStyles.bodyMedium.copyWith(color: Colors.white),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('EXPIRES',
                      style: AppTextStyles.caption.copyWith(color: Colors.white54, fontSize: 10)),
                  Text(
                    _expiryController.text.isEmpty ? 'MM/YY' : _expiryController.text,
                    style: AppTextStyles.bodyMedium.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required Color textColor,
    required Color cardColor,
    TextInputType? keyboardType,
    bool obscureText = false,
    TextCapitalization textCapitalization = TextCapitalization.none,
    List<TextInputFormatter>? inputFormatters,
    void Function(String)? onChanged,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        textCapitalization: textCapitalization,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        style: AppTextStyles.bodyLarge.copyWith(color: textColor),
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
          prefixIcon: Icon(icon, color: AppColors.primary),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: AppColors.textLight.withValues(alpha: 0.3))),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.primary, width: 2)),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.error)),
          filled: true,
          fillColor: cardColor,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  String _formatCardPreview(String text) {
    final cleaned = text.replaceAll(' ', '');
    final buffer = StringBuffer();
    for (int i = 0; i < cleaned.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(cleaned[i]);
    }
    final remaining = 16 - cleaned.length;
    for (int i = 0; i < remaining; i++) {
      if ((cleaned.length + i) % 4 == 0) buffer.write(' ');
      buffer.write('•');
    }
    return buffer.toString();
  }
}

// Custom formatter for card number (adds space every 4 digits)
class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll(' ', '');
    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(text[i]);
    }
    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}

// Custom formatter for expiry date (adds / after MM)
class _ExpiryDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text.replaceAll('/', '');
    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      if (i == 2) buffer.write('/');
      buffer.write(text[i]);
    }
    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}