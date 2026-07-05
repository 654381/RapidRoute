import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../l10n/app_l10n.dart';
import '../models/order_state.dart';

class BillScreen extends StatelessWidget {
  final AppOrder order;
  const BillScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = Theme.of(context).cardColor;
    final textColor = isDark ? Colors.white : AppColors.textPrimary;
    final subtextColor = isDark ? Colors.white60 : AppColors.textSecondary;

    final subtotal = order.total;
    const deliveryFee = 40.0;
    const tax = 0.0;
    final grandTotal = subtotal + deliveryFee + tax;

    final dateStr =
        '${order.placedAt.day.toString().padLeft(2, '0')}/'
        '${order.placedAt.month.toString().padLeft(2, '0')}/'
        '${order.placedAt.year}';
    final timeStr =
        '${order.placedAt.hour.toString().padLeft(2, '0')}:'
        '${order.placedAt.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          AppL10n.current.invoice,
          style: AppTextStyles.heading4.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => _shareInvoice(context),
            icon: const Icon(Icons.share_outlined),
            tooltip: 'Share',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Invoice Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'RAPID ROUTE',
                            style: AppTextStyles.heading3.copyWith(
                              color: AppColors.primary,
                              letterSpacing: 1.5,
                            ),
                          ),
                          Text(
                            AppL10n.current.billTagline,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: subtextColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'rapidroute@support.in',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: subtextColor,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'INVOICE',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '#${order.id}',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: subtextColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Divider(
                    color: isDark
                        ? Colors.white12
                        : AppColors.textLight.withValues(alpha: 0.4),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoTile(
                          AppL10n.current.billDate,
                          dateStr,
                          Icons.calendar_today_outlined,
                          textColor,
                          subtextColor,
                        ),
                      ),
                      Expanded(
                        child: _buildInfoTile(
                          AppL10n.current.billTime,
                          timeStr,
                          Icons.access_time,
                          textColor,
                          subtextColor,
                        ),
                      ),
                      Expanded(
                        child: _buildInfoTile(
                          AppL10n.current.billPayment,
                          _payLabel(order.paymentMethod),
                          Icons.payment_outlined,
                          textColor,
                          subtextColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _buildAddressRow(order.address, textColor, subtextColor),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Items
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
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
                  Text(
                    AppL10n.current.billOrderItems,
                    style: AppTextStyles.heading4.copyWith(color: textColor),
                  ),
                  const SizedBox(height: 14),
                  // Header row
                  Row(
                    children: [
                      Expanded(
                        flex: 4,
                        child: Text(
                          AppL10n.current.billItemLabel,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: subtextColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          AppL10n.current.billQty,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: subtextColor,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          AppL10n.current.billPrice,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: subtextColor,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                  Divider(
                    height: 20,
                    color: isDark
                        ? Colors.white12
                        : AppColors.textLight.withValues(alpha: 0.4),
                  ),
                  ...order.items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: Text(
                              item.product.name,
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: textColor,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              '${item.quantity}',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: subtextColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              '₹${(item.product.price * item.quantity).toStringAsFixed(2)}',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: textColor,
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    height: 20,
                    color: isDark
                        ? Colors.white12
                        : AppColors.textLight.withValues(alpha: 0.4),
                  ),
                  // Bill Summary
                  _buildBillRow(
                    AppL10n.current.subtotal,
                    '₹${subtotal.toStringAsFixed(2)}',
                    textColor,
                    subtextColor,
                  ),
                  const SizedBox(height: 8),
                  _buildBillRow(
                    AppL10n.current.deliveryFee,
                    '₹${deliveryFee.toStringAsFixed(2)}',
                    textColor,
                    subtextColor,
                  ),
                  const SizedBox(height: 8),
                  _buildBillRow(AppL10n.current.total, AppL10n.current.billTaxIncluded, textColor, subtextColor),
                  Divider(
                    height: 20,
                    color: isDark
                        ? Colors.white12
                        : AppColors.textLight.withValues(alpha: 0.4),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppL10n.current.billGrandTotal,
                        style: AppTextStyles.heading4.copyWith(
                          color: textColor,
                        ),
                      ),
                      Text(
                        '₹${grandTotal.toStringAsFixed(2)}',
                        style: AppTextStyles.heading4.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Thank you note
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.2),
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.favorite_rounded,
                    color: AppColors.primary,
                    size: 28,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppL10n.current.billThankYou,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AppL10n.current.billKeepRecord,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: subtextColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(
    String label,
    String value,
    IconData icon,
    Color textColor,
    Color subtextColor,
  ) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 18),
        const SizedBox(height: 4),
        Text(label, style: AppTextStyles.caption.copyWith(color: subtextColor)),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTextStyles.bodySmall.copyWith(
            color: textColor,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildAddressRow(
    String address,
    Color textColor,
    Color subtextColor,
  ) {
    return Row(
      children: [
        const Icon(Icons.location_on_outlined, color: AppColors.primary, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppL10n.current.billDeliveryAddress,
                style: AppTextStyles.caption.copyWith(color: subtextColor),
              ),
              Text(
                address.isNotEmpty ? address : AppL10n.current.billNotSpecified,
                style: AppTextStyles.bodySmall.copyWith(color: textColor),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBillRow(
    String label,
    String value,
    Color textColor,
    Color subtextColor,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(color: subtextColor),
        ),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(color: textColor),
        ),
      ],
    );
  }

  String _payLabel(String method) {
    switch (method.toLowerCase()) {
      case 'upi':
        return 'UPI';
      case 'card':
        return 'Card';
      case 'cod':
        return 'COD';
      default:
        return method;
    }
  }

  void _shareInvoice(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppL10n.current.billInvoiceShared),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
