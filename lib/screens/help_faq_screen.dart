import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../l10n/app_l10n.dart';

class HelpFaqScreen extends StatefulWidget {
  const HelpFaqScreen({super.key});

  @override
  State<HelpFaqScreen> createState() => _HelpFaqScreenState();
}

class _HelpFaqScreenState extends State<HelpFaqScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = '';

  List<MapEntry<String, String>> get _categoryEntries => [
    MapEntry(_catAll, AppL10n.current.faqCatAll),
    MapEntry(_catOrders, AppL10n.current.faqCatOrders),
    MapEntry(_catPayments, AppL10n.current.faqCatPayments),
    MapEntry(_catDelivery, AppL10n.current.faqCatDelivery),
    MapEntry(_catAccount, AppL10n.current.faqCatAccount),
    MapEntry(_catServices, AppL10n.current.faqCatServices),
  ];

  // Raw English category keys (for display-independent matching)
  static const _catAll = 'All';
  static const _catOrders = 'Orders';
  static const _catPayments = 'Payments';
  static const _catDelivery = 'Delivery';
  static const _catAccount = 'Account';
  static const _catServices = 'Services';

  static const List<_FaqItem> _faqs = [
    _FaqItem(category: _catOrders, qKey: 'q1', aKey: 'a1'),
    _FaqItem(category: _catOrders, qKey: 'q2', aKey: 'a2'),
    _FaqItem(category: _catOrders, qKey: 'q3', aKey: 'a3'),
    _FaqItem(category: _catPayments, qKey: 'q4', aKey: 'a4'),
    _FaqItem(category: _catPayments, qKey: 'q5', aKey: 'a5'),
    _FaqItem(category: _catPayments, qKey: 'q6', aKey: 'a6'),
    _FaqItem(category: _catDelivery, qKey: 'q7', aKey: 'a7'),
    _FaqItem(category: _catDelivery, qKey: 'q8', aKey: 'a8'),
    _FaqItem(category: _catDelivery, qKey: 'q9', aKey: 'a9'),
    _FaqItem(category: _catAccount, qKey: 'q10', aKey: 'a10'),
    _FaqItem(category: _catAccount, qKey: 'q11', aKey: 'a11'),
    _FaqItem(category: _catAccount, qKey: 'q12', aKey: 'a12'),
    _FaqItem(category: _catServices, qKey: 'q13', aKey: 'a13'),
    _FaqItem(category: _catServices, qKey: 'q14', aKey: 'a14'),
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = _catAll;
  }

  List<_FaqItem> get _filteredFaqs {
    return _faqs.where((faq) {
      final matchesCategory =
          _selectedCategory == _catAll || faq.category == _selectedCategory;
      final q = faq.question;
      final a = faq.answer;
      final matchesSearch = _searchQuery.isEmpty ||
          q.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          a.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = Theme.of(context).cardColor;
    final textColor = isDark ? Colors.white : AppColors.textPrimary;
    final subtextColor = isDark ? Colors.white60 : AppColors.textSecondary;
    final filtered = _filteredFaqs;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 24),
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    // AppBar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            AppL10n.current.faqTitle,
                            style: AppTextStyles.heading4.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        AppL10n.current.faqHowCanWeHelp,
                        style: AppTextStyles.heading3.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Search Bar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (v) => setState(() => _searchQuery = v),
                        decoration: InputDecoration(
                          hintText: AppL10n.current.faqSearchHint,
                          hintStyle: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: AppColors.primary,
                          ),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(
                                    Icons.clear,
                                    color: AppColors.textSecondary,
                                  ),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _searchQuery = '');
                                  },
                                )
                              : null,
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Category Chips
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 0, 0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _categoryEntries.map((entry) {
                    final isSelected = entry.key == _selectedCategory;
                    final cat = entry.value;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedCategory = entry.key),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary
                                : cardColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.textLight.withValues(alpha: 0.4),
                            ),
                          ),
                          child: Text(
                            cat,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: isSelected ? Colors.white : subtextColor,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),

          // FAQ Count
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Text(
                '${filtered.length} question${filtered.length != 1 ? 's' : ''} found',
                style: AppTextStyles.bodySmall.copyWith(color: subtextColor),
              ),
            ),
          ),

          // FAQ List
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            sliver: filtered.isEmpty
                ? SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(40),
                        child: Column(
                          children: [
                            Icon(
                              Icons.search_off_outlined,
                              size: 60,
                              color: subtextColor,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              AppL10n.current.faqNoResults,
                              style: AppTextStyles.heading4.copyWith(
                                color: textColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              AppL10n.current.faqNoResultsHint,
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: subtextColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                : SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _buildFaqTile(
                        filtered[index],
                        cardColor,
                        textColor,
                        subtextColor,
                      ),
                      childCount: filtered.length,
                    ),
                  ),
          ),

          // Still need help
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.support_agent_outlined,
                        color: AppColors.primary,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppL10n.current.faqStillNeedHelp,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: textColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            AppL10n.current.faqSupportTeam,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: subtextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(AppL10n.current.faqChat),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqTile(
    _FaqItem faq,
    Color cardColor,
    Color textColor,
    Color subtextColor,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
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
        child: Theme(
          data: Theme.of(context).copyWith(
            dividerColor: Colors.transparent,
          ),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 4,
            ),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            leading: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.help_outline_rounded,
                color: AppColors.primary,
                size: 18,
              ),
            ),
            title: Text(
              faq.question,
              style: AppTextStyles.bodyMedium.copyWith(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            trailing: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.primary,
                size: 20,
              ),
            ),
            children: [
              Text(
                faq.answer,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: subtextColor,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FaqItem {
  final String category; // raw English key for filtering
  final String qKey;
  final String aKey;
  const _FaqItem({required this.category, required this.qKey, required this.aKey});

  String get question {
    final l = AppL10n.current;
    switch (qKey) {
      case 'q1': return l.faqQ1;
      case 'q2': return l.faqQ2;
      case 'q3': return l.faqQ3;
      case 'q4': return l.faqQ4;
      case 'q5': return l.faqQ5;
      case 'q6': return l.faqQ6;
      case 'q7': return l.faqQ7;
      case 'q8': return l.faqQ8;
      case 'q9': return l.faqQ9;
      case 'q10': return l.faqQ10;
      case 'q11': return l.faqQ11;
      case 'q12': return l.faqQ12;
      case 'q13': return l.faqQ13;
      default: return l.faqQ14;
    }
  }

  String get answer {
    final l = AppL10n.current;
    switch (aKey) {
      case 'a1': return l.faqA1;
      case 'a2': return l.faqA2;
      case 'a3': return l.faqA3;
      case 'a4': return l.faqA4;
      case 'a5': return l.faqA5;
      case 'a6': return l.faqA6;
      case 'a7': return l.faqA7;
      case 'a8': return l.faqA8;
      case 'a9': return l.faqA9;
      case 'a10': return l.faqA10;
      case 'a11': return l.faqA11;
      case 'a12': return l.faqA12;
      case 'a13': return l.faqA13;
      default: return l.faqA14;
    }
  }
}
