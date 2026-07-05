import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../l10n/app_l10n.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();
  String _selectedTopicKey = 'general';
  bool _isSending = false;
  bool _hasSubmitted = false;

  static const _topicKeys = [
    'general', 'order', 'payment', 'refund', 'complaint', 'suggestion', 'other'
  ];

  List<String> get _topicLabels => [
    AppL10n.current.contactTopicGeneral,
    AppL10n.current.contactTopicOrder,
    AppL10n.current.contactTopicPayment,
    AppL10n.current.contactTopicRefund,
    AppL10n.current.contactTopicComplaint,
    AppL10n.current.contactTopicSuggestion,
    AppL10n.current.contactTopicOther,
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() => _hasSubmitted = true);
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      setState(() => _isSending = true);
      await Future.delayed(const Duration(seconds: 2));
      if (!mounted) return;
      setState(() => _isSending = false);

      _nameController.clear();
      _emailController.clear();
      _subjectController.clear();
      _messageController.clear();
      setState(() => _selectedTopicKey = 'general');

      _showConfirmation();
    }
  }

  void _showConfirmation() {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.mark_email_read_outlined,
                  color: AppColors.success,
                  size: 44,
                ),
              ),
              const SizedBox(height: 16),
              Text(AppL10n.current.contactMsgSent, style: AppTextStyles.heading3),
              const SizedBox(height: 8),
              Text(
                AppL10n.current.contactMsgSentBody,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(AppL10n.current.ok),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = Theme.of(context).cardColor;
    final textColor = isDark ? Colors.white : AppColors.textPrimary;
    final subtextColor = isDark ? Colors.white60 : AppColors.textSecondary;

    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.textLight),
    );
    final focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.primary, width: 2),
    );
    final fillColor =
        isDark ? Colors.white.withValues(alpha: 0.05) : AppColors.background;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 28),
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
              ),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          AppL10n.current.contactUsAppBarTitle,
                          style: AppTextStyles.heading4.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        AppL10n.current.contactUsHeadline,
                        style: AppTextStyles.heading3.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        AppL10n.current.contactUsSubtitle,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Contact Info Cards
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Row(
                children: [
                  Expanded(
                    child: _buildContactCard(
                      Icons.phone_outlined,
                      AppL10n.current.contactCallUs,
                      '1800-XXX-XXXX',
                      AppColors.primary,
                      cardColor,
                      textColor,
                      subtextColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildContactCard(
                      Icons.email_outlined,
                      AppL10n.current.contactEmailUs,
                      'support@rapidroute.in',
                      AppColors.info,
                      cardColor,
                      textColor,
                      subtextColor,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  Expanded(
                    child: _buildContactCard(
                      Icons.chat_bubble_outline,
                      AppL10n.current.contactLiveChat,
                      AppL10n.current.contactLiveChatAvail,
                      AppColors.secondary,
                      cardColor,
                      textColor,
                      subtextColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildContactCard(
                      Icons.access_time_outlined,
                      AppL10n.current.contactOfficeHours,
                      AppL10n.current.contactOfficeHoursVal,
                      AppColors.warning,
                      cardColor,
                      textColor,
                      subtextColor,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Contact Form
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              child: Container(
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
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppL10n.current.contactSendMessage,
                        style: AppTextStyles.heading4.copyWith(
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Name
                      TextFormField(
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(
                          labelText: AppL10n.current.fullName,
                          prefixIcon: const Icon(
                            Icons.person_outline,
                            color: AppColors.primary,
                          ),
                          border: inputBorder,
                          enabledBorder: inputBorder,
                          focusedBorder: focusedBorder,
                          filled: true,
                          fillColor: fillColor,
                        ),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Enter your name' : null,
                      ),
                      const SizedBox(height: 14),
                      // Email
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: AppL10n.current.email,
                          prefixIcon: const Icon(
                            Icons.email_outlined,
                            color: AppColors.primary,
                          ),
                          border: inputBorder,
                          enabledBorder: inputBorder,
                          focusedBorder: focusedBorder,
                          filled: true,
                          fillColor: fillColor,
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Enter your email';
                          }
                          if (_hasSubmitted && (!v.contains('@') || !v.contains('.'))) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      // Topic Dropdown
                      DropdownButtonFormField<String>(
                        value: _selectedTopicKey,
                        decoration: InputDecoration(
                          labelText: AppL10n.current.contactTopic,
                          prefixIcon: const Icon(
                            Icons.category_outlined,
                            color: AppColors.primary,
                          ),
                          border: inputBorder,
                          enabledBorder: inputBorder,
                          focusedBorder: focusedBorder,
                          filled: true,
                          fillColor: fillColor,
                        ),
                        dropdownColor: cardColor,
                        items: List.generate(_topicKeys.length, (i) {
                          return DropdownMenuItem(
                            value: _topicKeys[i],
                            child: Text(
                              _topicLabels[i],
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: textColor,
                              ),
                            ),
                          );
                        }),
                        onChanged: (v) {
                          if (v != null) setState(() => _selectedTopicKey = v);
                        },
                      ),
                      const SizedBox(height: 14),
                      // Subject
                      TextFormField(
                        controller: _subjectController,
                        decoration: InputDecoration(
                          labelText: AppL10n.current.contactSubject,
                          prefixIcon: const Icon(
                            Icons.subject_outlined,
                            color: AppColors.primary,
                          ),
                          border: inputBorder,
                          enabledBorder: inputBorder,
                          focusedBorder: focusedBorder,
                          filled: true,
                          fillColor: fillColor,
                        ),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Enter a subject' : null,
                      ),
                      const SizedBox(height: 14),
                      // Message
                      TextFormField(
                        controller: _messageController,
                        maxLines: 5,
                        decoration: InputDecoration(
                          labelText: AppL10n.current.contactMessage,
                          alignLabelWithHint: true,
                          prefixIcon: const Padding(
                            padding: EdgeInsets.only(bottom: 72),
                            child: Icon(
                              Icons.message_outlined,
                              color: AppColors.primary,
                            ),
                          ),
                          border: inputBorder,
                          enabledBorder: inputBorder,
                          focusedBorder: focusedBorder,
                          filled: true,
                          fillColor: fillColor,
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please write your message';
                          }
                          if (_hasSubmitted && v.trim().length < 20) {
                            return 'Message must be at least 20 characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _isSending ? null : _send,
                          child: _isSending
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.5,
                                  ),
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.send_outlined, size: 18),
                                    const SizedBox(width: 8),
                                    Text(
                                      AppL10n.current.contactSendBtn,
                                      style: AppTextStyles.button,
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard(
    IconData icon,
    String title,
    String value,
    Color color,
    Color cardColor,
    Color textColor,
    Color subtextColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: AppTextStyles.bodySmall.copyWith(
              color: subtextColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: AppTextStyles.bodySmall.copyWith(
              color: textColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
