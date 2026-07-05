import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../l10n/app_l10n.dart';
import '../models/product.dart';
import '../models/cart_state.dart';
import '../models/service_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/service_card.dart';
import 'provider_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Product> _searchResults = [];
  List<ServiceProvider> _serviceResults = [];
  bool _isSearching = false;
  String _selectedFilter = 'All';

  // Raw filter keys — language-independent
  static const _filterAll = 'All';
  static const _filterGrocery = 'Grocery';
  static const _filterVegetables = 'Vegetables';
  static const _filterFruits = 'Fruits';
  static const _filterDairy = 'Dairy';
  static const _filterServices = 'Services';

  // Maps filter key → product categoryId
  static const _catIdMap = <String, String>{
    'Grocery': '1',
    'Vegetables': '2',
    'Fruits': '3',
    'Dairy': '4',
  };

  List<MapEntry<String, String>> get _filterEntries => [
    MapEntry(_filterAll, AppL10n.current.searchAll),
    MapEntry(_filterGrocery, AppL10n.current.searchGrocery),
    MapEntry(_filterVegetables, AppL10n.current.searchVegetables),
    MapEntry(_filterFruits, AppL10n.current.searchFruits),
    MapEntry(_filterDairy, AppL10n.current.searchDairy),
    MapEntry(_filterServices, AppL10n.current.searchServicesFilter),
  ];

  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
        _serviceResults = [];
        _isSearching = false;
      });
      return;
    }

    setState(() {
      _isSearching = true;
      final q = query.toLowerCase();

      // Products (hidden when Services-only filter is active)
      if (_selectedFilter != _filterServices) {
        _searchResults = mockProducts.where((p) {
          final matchesQuery = p.name.toLowerCase().contains(q) ||
              p.description.toLowerCase().contains(q);
          if (!matchesQuery) return false;
          if (_selectedFilter == _filterAll) return true;
          final catId = _catIdMap[_selectedFilter];
          return p.categoryId == catId;
        }).toList();
      } else {
        _searchResults = [];
      }

      // Services (shown for All or Services filter)
      if (_selectedFilter == _filterAll || _selectedFilter == _filterServices) {
        _serviceResults = mockServiceProviders.where((s) {
          return s.name.toLowerCase().contains(q) ||
              s.profession.toLowerCase().contains(q) ||
              s.skills.any((skill) => skill.toLowerCase().contains(q));
        }).toList();
      } else {
        _serviceResults = [];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : AppColors.background,
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios,
              color: isDark ? Colors.white : AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Container(
          height: 45,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2A2A2A) : AppColors.background,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: _searchController,
            autofocus: true,
            onChanged: _performSearch,
            style: TextStyle(color: isDark ? Colors.white : AppColors.textPrimary),
            decoration: InputDecoration(
              hintText: AppL10n.current.searchHint,
              hintStyle: AppTextStyles.bodyMedium.copyWith(
                color: isDark ? Colors.white38 : AppColors.textLight,
              ),
              prefixIcon: Icon(
                Icons.search,
                color: isDark ? Colors.white54 : AppColors.textSecondary,
              ),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: () {
                        _searchController.clear();
                        _performSearch('');
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Filter chips — always visible
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: Row(
              children: _filterEntries.map((entry) {
                final isSelected = entry.key == _selectedFilter;
                return GestureDetector(
                  onTap: () {
                    setState(() => _selectedFilter = entry.key);
                    if (_searchController.text.isNotEmpty) {
                      _performSearch(_searchController.text);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : (isDark ? const Color(0xFF2A2A2A) : Colors.white),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : (isDark ? Colors.white24 : AppColors.textLight),
                      ),
                    ),
                    child: Text(
                      entry.value,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : (isDark ? Colors.white : AppColors.textPrimary),
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: _isSearching
                ? _buildSearchResults()
                : _buildSearchSuggestions(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSuggestions() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search,
                size: 64,
                color: isDark ? Colors.white30 : AppColors.textLight),
            const SizedBox(height: 16),
            Text(
              AppL10n.current.searchEmptyTitle,
              style: AppTextStyles.heading4.copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              AppL10n.current.searchEmptySubtitle,
              style: AppTextStyles.bodyMedium.copyWith(
                color: isDark ? Colors.white60 : AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    final hasProducts = _searchResults.isNotEmpty;
    final hasServices = _serviceResults.isNotEmpty;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : AppColors.textPrimary;

    if (!hasProducts && !hasServices) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off,
                size: 64,
                color: isDark ? Colors.white30 : AppColors.textLight),
            const SizedBox(height: 16),
            Text(
              AppL10n.current.faqNoResults,
              style: AppTextStyles.heading4.copyWith(
                  color: isDark ? Colors.white : AppColors.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              AppL10n.current.searchNoResultsHint,
              style: AppTextStyles.bodyMedium.copyWith(
                color: isDark ? Colors.white60 : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    final totalCount = _searchResults.length + _serviceResults.length;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Text(
              '$totalCount ${AppL10n.current.searchResultsFound}',
              style: AppTextStyles.bodySmall.copyWith(
                  color: isDark ? Colors.white60 : AppColors.textSecondary),
            ),
          ),
          if (hasProducts)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: _searchResults.length,
              itemBuilder: (context, index) {
                return ProductCard(
                  product: _searchResults[index],
                  onTap: () {},
                  onAddToCart: () {
                    cartState.addItem(_searchResults[index]);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${_searchResults[index].name} ${AppL10n.current.addedToCart}',
                        ),
                        backgroundColor: AppColors.primary,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                );
              },
            ),
          if (hasServices) ...[
            if (hasProducts) const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(
                AppL10n.current.searchServicesFilter,
                style: AppTextStyles.heading4.copyWith(color: textColor),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: _serviceResults
                    .map((provider) => ServiceCard(
                          provider: provider,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ProviderDetailScreen(provider: provider),
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ),
          ],
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
