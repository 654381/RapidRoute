import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../models/category.dart';
import '../models/service_provider.dart';
import '../widgets/service_card.dart';
import 'provider_detail_screen.dart';
import '../l10n/app_l10n.dart';

class ServicesScreen extends StatefulWidget {
  final VoidCallback? onBack;
  final String? initialCategoryId;

  const ServicesScreen({super.key, this.onBack, this.initialCategoryId});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  late String _selectedCategoryId;
  bool _isSearching = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedCategoryId = widget.initialCategoryId ?? '5';
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// When a search query is present, search all providers regardless of
  /// category. Otherwise return providers for the selected category.
  List<ServiceProvider> get _displayedProviders {
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      return mockServiceProviders.where((p) =>
        p.name.toLowerCase().contains(q) ||
        p.profession.toLowerCase().contains(q) ||
        p.skills.any((s) => s.toLowerCase().contains(q)) ||
        p.location.toLowerCase().contains(q),
      ).toList();
    }
    return getProvidersByCategory(_selectedCategoryId);
  }

  void _startSearch() => setState(() => _isSearching = true);

  void _stopSearch() => setState(() {
    _isSearching = false;
    _searchQuery = '';
    _searchController.clear();
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = Theme.of(context).cardColor;
    final textColor = isDark ? Colors.white : AppColors.textPrimary;
    final providers = _displayedProviders;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: textColor),
          onPressed: () {
            if (_isSearching) {
              _stopSearch();
            } else if (widget.onBack != null) {
              widget.onBack!();
            } else {
              Navigator.pop(context);
            }
          },
        ),
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (v) => setState(() => _searchQuery = v),
                style: TextStyle(color: textColor),
                decoration: InputDecoration(
                  hintText: AppL10n.current.searchProviders,
                  hintStyle: TextStyle(color: AppColors.textSecondary),
                  border: InputBorder.none,
                ),
              )
            : Text(
                AppL10n.current.servicesTitle,
                style: AppTextStyles.heading2.copyWith(color: textColor),
              ),
        actions: [
          _isSearching
              ? IconButton(
                  icon: Icon(Icons.close, color: textColor),
                  onPressed: _stopSearch,
                )
              : IconButton(
                  icon: Icon(Icons.search, color: textColor),
                  onPressed: _startSearch,
                ),
        ],
      ),
      body: Column(
        children: [
          // Service Categories — always visible when no query is typed
          if (_searchQuery.isEmpty)
            Container(
              color: cardColor,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: serviceCategories.map((category) {
                    final isSelected = _selectedCategoryId == category.id;
                    return GestureDetector(
                      onTap: () => setState(() {
                        _selectedCategoryId = category.id;
                      }),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary : cardColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : (isDark ? Colors.white24 : AppColors.textLight),
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: AppColors.primary.withValues(alpha: 0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ]
                              : null,
                        ),
                        child: Row(
                          children: [
                            Text(category.icon, style: const TextStyle(fontSize: 20)),
                            const SizedBox(width: 8),
                            Text(
                              category.localizedName,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isSelected ? Colors.white : textColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          // Providers List
          Expanded(
            child: providers.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.handyman_outlined,
                          size: 64,
                          color: AppColors.textLight,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          AppL10n.current.noProvidersAvailable,
                          style: AppTextStyles.heading4,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppL10n.current.checkBackLater,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: providers.length,
                    itemBuilder: (context, index) {
                      return ServiceCard(
                        provider: providers[index],
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProviderDetailScreen(provider: providers[index]),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
