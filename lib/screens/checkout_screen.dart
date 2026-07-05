import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../l10n/app_l10n.dart';
import '../models/cart_state.dart';
import '../models/order_state.dart';
import '../models/user_state.dart';
import '../models/payment_method_state.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _pincodeController = TextEditingController();

  // Inline card entry
  final _cardNumCtrl = TextEditingController();
  final _cardHolderCtrl = TextEditingController();
  final _cardExpiryCtrl = TextEditingController();
  final _cardCvvCtrl = TextEditingController();

  // Inline UPI entry
  final _upiCtrl = TextEditingController();

  String _paymentMethod = 'cod';
  bool _isProcessing = false;
  bool _hasSubmitted = false;
  // null = show inline form; non-null = selected saved method ID
  String? _selectedCardId;
  String? _selectedUpiId;

  @override
  void initState() {
    super.initState();
    // Pre-fill delivery details from saved profile
    _nameController.text = userState.userName;
    _phoneController.text = userState.phoneNumber;
    if (userState.address.isNotEmpty) {
      _addressController.text = userState.address;
    }
    // Pre-select saved payment method type
    if (userState.savedPaymentType.isNotEmpty) {
      _paymentMethod = userState.savedPaymentType;
    }
    // Load saved payment methods and auto-select first
    paymentMethodState.addListener(_onPaymentMethodChanged);
    if (paymentMethodState.methods.isEmpty) {
      paymentMethodState.load().then((_) {
        if (mounted) _autoSelectSavedMethods();
      });
    } else {
      _autoSelectSavedMethods();
    }
  }

  void _autoSelectSavedMethods() {
    final cards = paymentMethodState.cards;
    final upis = paymentMethodState.upis;
    if (_selectedCardId == null && cards.isNotEmpty) {
      _selectedCardId = cards.first.id;
      if (mounted) setState(() {});
    }
    if (_selectedUpiId == null && upis.isNotEmpty) {
      _selectedUpiId = upis.first.id;
      if (mounted) setState(() {});
    }
  }

  void _onPaymentMethodChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    paymentMethodState.removeListener(_onPaymentMethodChanged);
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pincodeController.dispose();
    _cardNumCtrl.dispose();
    _cardHolderCtrl.dispose();
    _cardExpiryCtrl.dispose();
    _cardCvvCtrl.dispose();
    _upiCtrl.dispose();
    super.dispose();
  }

  void _submitOrder() async {
    setState(() => _hasSubmitted = true);
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isProcessing = true;
      });

      // Simulate processing delay
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      // Save order before clearing cart
      final address =
          '${_addressController.text.trim()}, ${_cityController.text.trim()} - ${_pincodeController.text.trim()}';
      orderState.addOrder(
        items: List.from(cartState.items),
        total: cartState.total,
        address: address,
        paymentMethod: _paymentMethod,
      );

      // Clear the cart
      cartState.clear();

      // Show success dialog
      _showOrderConfirmationDialog();
    }
  }

  void _showOrderConfirmationDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Success Animation
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 60,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                AppL10n.current.orderConfirmed,
                style: AppTextStyles.heading2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                AppL10n.current.orderConfirmedMsg,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Order #${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Close dialog
                    Navigator.of(context).pop(); // Go back to cart
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    AppL10n.current.continueShoppingBtn,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subtotal = cartState.total;
    const deliveryFee = 40.0;
    final total = subtotal + deliveryFee;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded,
              color: isDark ? Colors.white : AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(AppL10n.current.checkout, style: AppTextStyles.heading3.copyWith(
          color: isDark ? Colors.white : AppColors.textPrimary,
        )),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Delivery Address Section
                _buildSectionTitle(
                  AppL10n.current.deliveryAddress,
                  Icons.location_on_outlined,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _nameController,
                  label: AppL10n.current.fullName,
                  hint: AppL10n.current.enterYourName,
                  icon: Icons.person_outline,
                  validator: (value) {
                    if (!_hasSubmitted) return null;
                    if (value == null || value.isEmpty) return AppL10n.current.requiredField;
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  controller: _phoneController,
                  label: AppL10n.current.phoneNumber,
                  hint: AppL10n.current.enterPhone,
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (!_hasSubmitted) return null;
                    if (value == null || value.isEmpty) return AppL10n.current.requiredField;
                    if (value.length < 10) return AppL10n.current.requiredField;
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  controller: _addressController,
                  label: AppL10n.current.address,
                  hint: AppL10n.current.enterAddress,
                  icon: Icons.home_outlined,
                  maxLines: 2,
                  validator: (value) {
                    if (!_hasSubmitted) return null;
                    if (value == null || value.isEmpty) return AppL10n.current.requiredField;
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        controller: _cityController,
                        label: AppL10n.current.city,
                        hint: AppL10n.current.enterCity,
                        icon: Icons.location_city_outlined,
                        validator: (value) {
                          if (!_hasSubmitted) return null;
                          if (value == null || value.isEmpty) return AppL10n.current.requiredField;
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildTextField(
                        controller: _pincodeController,
                        label: AppL10n.current.pincode,
                        hint: AppL10n.current.enterPincode,
                        icon: Icons.pin_drop_outlined,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (!_hasSubmitted) return null;
                          if (value == null || value.isEmpty) return AppL10n.current.requiredField;
                          if (value.length != 6) return AppL10n.current.requiredField;
                          return null;
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Payment Method Section
                _buildSectionTitle(AppL10n.current.paymentMethod, Icons.payment_outlined),
                const SizedBox(height: 16),
                _buildPaymentOption(
                  'cod', AppL10n.current.cashOnDelivery, AppL10n.current.codSubtitle, Icons.money_outlined,
                ),
                const SizedBox(height: 12),
                _buildPaymentOption(
                  'upi', AppL10n.current.upiPayment, AppL10n.current.upiSubtitle, Icons.account_balance_wallet_outlined,
                ),
                const SizedBox(height: 12),
                _buildPaymentOption(
                  'card', AppL10n.current.creditDebitCard, AppL10n.current.cardSubtitle, Icons.credit_card_outlined,
                ),

                // ── Card inline section ──────────────────────────────────
                if (_paymentMethod == 'card') ...[
                  const SizedBox(height: 12),
                  ...paymentMethodState.cards.map((m) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _buildSavedMethodTile(
                      id: m.id,
                      icon: Icons.credit_card,
                      title: '•••• •••• •••• ${m.cardLast4}',
                      subtitle: m.cardHolder.isNotEmpty ? m.cardHolder : 'Saved card',
                      selectedId: _selectedCardId,
                      onSelect: (id) => setState(() => _selectedCardId = id),
                      isDark: isDark,
                    ),
                  )),
                  if (paymentMethodState.cards.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildSavedMethodTile(
                        id: null,
                        icon: Icons.add_card,
                        title: 'Add new card',
                        subtitle: 'Enter card details below',
                        selectedId: _selectedCardId,
                        onSelect: (id) => setState(() => _selectedCardId = id),
                        isDark: isDark,
                      ),
                    ),
                  ],
                  if (_selectedCardId == null) ...[
                    _buildCardForm(isDark),
                  ],
                ],

                // ── UPI inline section ───────────────────────────────────
                if (_paymentMethod == 'upi') ...[
                  const SizedBox(height: 12),
                  ...paymentMethodState.upis.map((m) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _buildSavedMethodTile(
                      id: m.id,
                      icon: Icons.account_balance_wallet_outlined,
                      title: m.upiId,
                      subtitle: 'UPI ID',
                      selectedId: _selectedUpiId,
                      onSelect: (id) => setState(() => _selectedUpiId = id),
                      isDark: isDark,
                    ),
                  )),
                  if (paymentMethodState.upis.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildSavedMethodTile(
                        id: null,
                        icon: Icons.add,
                        title: 'Add new UPI ID',
                        subtitle: 'Enter UPI ID below',
                        selectedId: _selectedUpiId,
                        onSelect: (id) => setState(() => _selectedUpiId = id),
                        isDark: isDark,
                      ),
                    ),
                  ],
                  if (_selectedUpiId == null) ...[
                    _buildUpiForm(isDark),
                  ],
                ],

                const SizedBox(height: 24),

                // Order Summary Section
                _buildSectionTitle(
                  AppL10n.current.orderSummary,
                  Icons.receipt_long_outlined,
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${AppL10n.current.items} (${cartState.itemCount})',
                            style: AppTextStyles.bodyMedium,
                          ),
                          Text(
                            '₹${subtotal.toStringAsFixed(0)}',
                            style: AppTextStyles.bodyMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(AppL10n.current.deliveryFee, style: AppTextStyles.bodyMedium),
                          Text(
                            '₹${deliveryFee.toStringAsFixed(0)}',
                            style: AppTextStyles.bodyMedium,
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(AppL10n.current.total, style: AppTextStyles.heading4),
                          Text(
                            '₹${total.toStringAsFixed(0)}',
                            style: AppTextStyles.heading4.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 100), // Space for bottom button
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isProcessing ? null : _submitOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.6),
              ),
              child: _isProcessing
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      '${AppL10n.current.placeOrder} • ₹${total.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 24),
        const SizedBox(width: 8),
        Text(title, style: AppTextStyles.heading4),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fieldFill = isDark ? const Color(0xFF2A2A2A) : Colors.white;
    final textColor = isDark ? Colors.white : AppColors.textPrimary;
    final labelColor = isDark ? Colors.white70 : AppColors.textSecondary;
    return Container(
      decoration: BoxDecoration(
        color: fieldFill,
        borderRadius: BorderRadius.circular(12),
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
        maxLines: maxLines,
        validator: validator,
        style: TextStyle(color: textColor),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: labelColor),
          floatingLabelStyle: TextStyle(color: AppColors.primary),
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          prefixIcon: Icon(icon, color: AppColors.textSecondary),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.primary, width: 1.5),
          ),
          filled: true,
          fillColor: fieldFill,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          errorStyle: const TextStyle(color: Colors.red),
        ),
      ),
    );
  }

  Widget _buildPaymentOption(
    String value,
    String title,
    String subtitle,
    IconData icon,
  ) {
    final isSelected = _paymentMethod == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          _paymentMethod = value;
        });
      },
      child: Builder(builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.transparent,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withValues(alpha: 0.1)
                    : AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.textLight,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
        );
      }),
    );
  }

  Widget _buildSavedPaymentBanner({
    required IconData icon,
    required String label,
    required String detail,
    required bool isDark,
    Widget? trailingAction,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  detail,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isDark ? Colors.white70 : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (trailingAction != null) trailingAction,
        ],
      ),
    );
  }

  Widget _buildSavedMethodTile({
    required String? id,
    required IconData icon,
    required String title,
    required String subtitle,
    required String? selectedId,
    required void Function(String?) onSelect,
    required bool isDark,
  }) {
    final isSelected = selectedId == id;
    return GestureDetector(
      onTap: () => onSelect(id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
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
                color: isSelected
                    ? AppColors.primary.withValues(alpha: 0.1)
                    : AppColors.background,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon,
                  color: isSelected ? AppColors.primary : AppColors.textSecondary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      )),
                  if (subtitle.isNotEmpty)
                    Text(subtitle,
                        style: AppTextStyles.bodySmall
                            .copyWith(color: AppColors.textSecondary)),
                ],
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.textLight, width: 2),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 11,
                        height: 11,
                        decoration: const BoxDecoration(
                            color: AppColors.primary, shape: BoxShape.circle),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardForm(bool isDark) {
    final fieldFill = isDark ? const Color(0xFF2A2A2A) : Colors.white;
    final textColor = isDark ? Colors.white : AppColors.textPrimary;
    final labelColor = isDark ? Colors.white70 : AppColors.textSecondary;

    InputDecoration _dec(String label, IconData icon) => InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: labelColor),
          floatingLabelStyle: TextStyle(color: AppColors.primary),
          prefixIcon: Icon(icon, color: AppColors.textSecondary),
          filled: true,
          fillColor: fieldFill,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.credit_card, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                AppL10n.current.creditDebitCard,
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Card number
          TextFormField(
            controller: _cardNumCtrl,
            keyboardType: TextInputType.number,
            style: TextStyle(color: textColor),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(16),
              _CardNumberFormatter(),
            ],
            onChanged: (_) => setState(() {}),
            decoration: _dec(AppL10n.current.cardNumber, Icons.credit_card),
            validator: (_paymentMethod == 'card' && _selectedCardId == null)
                ? (v) {
                    if (!_hasSubmitted) return null;
                    if (v == null || v.replaceAll(' ', '').length < 16)
                      return AppL10n.current.cardNumberError;
                    return null;
                  }
                : null,
          ),
          const SizedBox(height: 12),
          // Card holder
          TextFormField(
            controller: _cardHolderCtrl,
            style: TextStyle(color: textColor),
            textCapitalization: TextCapitalization.words,
            decoration: _dec(AppL10n.current.cardHolderName, Icons.person_outline),
            validator: (_paymentMethod == 'card' && _selectedCardId == null)
                ? (v) {
                    if (!_hasSubmitted) return null;
                    if (v == null || v.trim().isEmpty)
                      return AppL10n.current.cardHolderNameError;
                    return null;
                  }
                : null,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              // Expiry
              Expanded(
                child: TextFormField(
                  controller: _cardExpiryCtrl,
                  keyboardType: TextInputType.number,
                  style: TextStyle(color: textColor),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(4),
                    _ExpiryFormatter(),
                  ],
                  decoration: _dec('MM/YY', Icons.calendar_today_outlined),
                  validator: (_paymentMethod == 'card' && _selectedCardId == null)
                      ? (v) {
                          if (!_hasSubmitted) return null;
                          if (v == null || v.length < 5)
                            return AppL10n.current.expiryError;
                          return null;
                        }
                      : null,
                ),
              ),
              const SizedBox(width: 12),
              // CVV
              Expanded(
                child: TextFormField(
                  controller: _cardCvvCtrl,
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  style: TextStyle(color: textColor),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(3),
                  ],
                  decoration: _dec('CVV', Icons.lock_outline),
                  validator: (_paymentMethod == 'card' && _selectedCardId == null)
                      ? (v) {
                          if (!_hasSubmitted) return null;
                          if (v == null || v.length < 3)
                            return AppL10n.current.cvvError;
                          return null;
                        }
                      : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUpiForm(bool isDark) {
    final fieldFill = isDark ? const Color(0xFF2A2A2A) : Colors.white;
    final textColor = isDark ? Colors.white : AppColors.textPrimary;
    final labelColor = isDark ? Colors.white70 : AppColors.textSecondary;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.account_balance_wallet_outlined,
                  color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                AppL10n.current.upiPayment,
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _upiCtrl,
            style: TextStyle(color: textColor),
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: AppL10n.current.upiIdHint,
              labelStyle: TextStyle(color: labelColor),
              floatingLabelStyle: TextStyle(color: AppColors.primary),
              prefixIcon:
                  Icon(Icons.alternate_email, color: AppColors.textSecondary),
              filled: true,
              fillColor: fieldFill,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                    const BorderSide(color: AppColors.primary, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.red)),
              focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      const BorderSide(color: Colors.red, width: 1.5)),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
            validator: (_paymentMethod == 'upi' && _selectedUpiId == null)
                ? (v) {
                    if (!_hasSubmitted) return null;
                    if (v == null || v.trim().isEmpty)
                      return AppL10n.current.upiIdError;
                    if (!v.contains('@'))
                      return AppL10n.current.upiIdFormatError;
                    return null;
                  }
                : null,
          ),
        ],
      ),
    );
  }
}

class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(' ', '');
    final buf = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) buf.write(' ');
      buf.write(digits[i]);
    }
    return TextEditingValue(
      text: buf.toString(),
      selection: TextSelection.collapsed(offset: buf.length),
    );
  }
}

class _ExpiryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll('/', '');
    final buf = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2) buf.write('/');
      buf.write(digits[i]);
    }
    return TextEditingValue(
      text: buf.toString(),
      selection: TextSelection.collapsed(offset: buf.length),
    );
  }
}
