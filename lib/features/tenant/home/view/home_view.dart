import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../controller/home_controller.dart';

/// Elegant Real Estate Browse Screen
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // Header with Profile
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Profile Picture
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                          image: const DecorationImage(
                            image: NetworkImage(
                              'https://i.pravatar.cc/150?img=12',
                            ),
                            fit: BoxFit.cover,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.2),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                      ),
                      // Notification Icon
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.border, width: 1),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 12,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.notifications_none_rounded,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Greeting
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tanijla Wahed',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Hello! 👋',
                        style: Theme.of(context).textTheme.displaySmall
                            ?.copyWith(
                              fontSize: 36,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Good to see you',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Property Category Tabs
              SliverToBoxAdapter(
                child: Container(
                  margin: const EdgeInsets.only(top: 24, bottom: 20),
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Obx(
                    () => Row(
                      children: [
                        _buildCategoryTab(
                          'For Sale',
                          Icons.sell_outlined,
                          0,
                          controller.selectedCategory.value,
                        ),
                        const SizedBox(width: 12),
                        _buildCategoryTab(
                          'For Rent',
                          Icons.home_outlined,
                          1,
                          controller.selectedCategory.value,
                        ),
                        const SizedBox(width: 12),
                        _buildCategoryTab(
                          'PG/Hostel',
                          Icons.bed_outlined,
                          2,
                          controller.selectedCategory.value,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Search Bar
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.cardBackground,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.border,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.search_rounded,
                                color: AppColors.textTertiary,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Search - Apartment, House...',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: AppColors.textTertiary),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: () => _showFilterSheet(context),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.textPrimary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.tune_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Property Cards Grid
              SliverPadding(
                padding: const EdgeInsets.all(24),
                sliver: Obx(
                  () => SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.75,
                        ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _buildPropertyCard(context, index),
                      childCount: _getPropertiesByCategory().length,
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildCategoryTab(
    String label,
    IconData icon,
    int index,
    int selectedIndex,
  ) {
    final isSelected = index == selectedIndex;
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.changeCategory(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.textPrimary
                : AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.textPrimary : AppColors.border,
              width: 1.5,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.textPrimary.withValues(alpha: 0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: isSelected ? Colors.white : AppColors.textSecondary,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Map<String, String>> _getPropertiesByCategory() {
    if (controller.selectedCategory.value == 0) {
      // For Sale - Apartments/Houses
      return [
        {
          'price': '₹2.5 Cr',
          'beds': '5',
          'baths': '4',
          'sqft': '2,350',
          'address': 'DLF Phase 5, Gurugram, Haryana',
          'image':
              'https://images.unsplash.com/photo-1600585154340-be7f7a98bb24?w=400',
          'badge': 'For Sale',
          'rating': '4.3',
        },
        {
          'price': '₹1.8 Cr',
          'beds': '3',
          'baths': '3',
          'sqft': '1,850',
          'address': 'Koramangala, Bangalore, Karnataka',
          'image':
              'https://images.unsplash.com/photo-1600585154526-990dced4db0d?w=400',
          'badge': 'For Sale',
          'rating': '4.7',
        },
        {
          'price': '₹3.2 Cr',
          'beds': '6',
          'baths': '5',
          'sqft': '3,200',
          'address': 'Jubilee Hills, Hyderabad, Telangana',
          'image':
              'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=400',
          'badge': 'For Sale',
          'rating': '4.5',
        },
        {
          'price': '₹2.2 Cr',
          'beds': '5',
          'baths': '4',
          'sqft': '2,650',
          'address': 'Whitefield, Bangalore, Karnataka',
          'image':
              'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?w=400',
          'badge': 'For Sale',
          'rating': '4.6',
        },
      ];
    } else if (controller.selectedCategory.value == 1) {
      // For Rent - Monthly Rentals
      return [
        {
          'price': '₹85,000/mo',
          'beds': '4',
          'baths': '4',
          'sqft': '2,350',
          'address': 'Bandra West, Mumbai, Maharashtra',
          'image':
              'https://images.unsplash.com/photo-1600047509807-ba8f99d2cdde?w=400',
          'badge': 'For Rent',
          'rating': '4.3',
        },
        {
          'price': '₹65,000/mo',
          'beds': '4',
          'baths': '3',
          'sqft': '2,100',
          'address': 'Andheri East, Mumbai, Maharashtra',
          'image':
              'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=400',
          'badge': 'For Rent',
          'rating': '4.2',
        },
        {
          'price': '₹45,000/mo',
          'beds': '3',
          'baths': '2',
          'sqft': '1,650',
          'address': 'Indiranagar, Bangalore, Karnataka',
          'image':
              'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=400',
          'badge': 'For Rent',
          'rating': '4.4',
        },
        {
          'price': '₹55,000/mo',
          'beds': '3',
          'baths': '3',
          'sqft': '1,900',
          'address': 'Powai, Mumbai, Maharashtra',
          'image':
              'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=400',
          'badge': 'For Rent',
          'rating': '4.1',
        },
      ];
    } else {
      // PG/Hostel - For Students
      return [
        {
          'price': '₹12,000/mo',
          'beds': '2',
          'baths': '1',
          'sqft': 'Shared',
          'address': 'HSR Layout, Bangalore, Karnataka',
          'image':
              'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?w=400',
          'badge': 'PG',
          'rating': '4.2',
        },
        {
          'price': '₹15,000/mo',
          'beds': '3',
          'baths': '2',
          'sqft': 'Shared',
          'address': 'Malviya Nagar, Delhi',
          'image':
              'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=400',
          'badge': 'Hostel',
          'rating': '4.5',
        },
        {
          'price': '₹10,000/mo',
          'beds': '4',
          'baths': '2',
          'sqft': 'Shared',
          'address': 'Kothrud, Pune, Maharashtra',
          'image':
              'https://images.unsplash.com/photo-1554995207-c18c203602cb?w=400',
          'badge': 'PG',
          'rating': '4.0',
        },
        {
          'price': '₹18,000/mo',
          'beds': '2',
          'baths': '1',
          'sqft': 'Shared',
          'address': 'Koramangala, Bangalore, Karnataka',
          'image':
              'https://images.unsplash.com/photo-1631889993959-41b4e9c6e3c5?w=400',
          'badge': 'PG',
          'rating': '4.3',
        },
        {
          'price': '₹14,000/mo',
          'beds': '3',
          'baths': '2',
          'sqft': 'Shared',
          'address': 'Gachibowli, Hyderabad, Telangana',
          'image':
              'https://images.unsplash.com/photo-1595526114035-0d45ed16cfbf?w=400',
          'badge': 'Hostel',
          'rating': '4.1',
        },
      ];
    }
  }

  Widget _buildPropertyCard(BuildContext context, int index) {
    final properties = _getPropertiesByCategory();

    final property = properties[index % properties.length];

    return GestureDetector(
      onTap: () {
        print('Card tapped: ${property['address']}');
        Get.toNamed('/property-detail', arguments: property);
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Property Image
            Stack(
              children: [
                Container(
                  height: 110,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    image: DecorationImage(
                      image: NetworkImage(property['image']!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Badge
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: property['badge'] == 'For Sale'
                          ? AppColors.textPrimary
                          : AppColors.primary,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      property['badge']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                // Rating
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: AppColors.star,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          property['rating']!,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Property Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      property['price']!,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        _buildSpec(Icons.bed_outlined, property['beds']!),
                        const SizedBox(width: 8),
                        _buildSpec(Icons.bathroom_outlined, property['baths']!),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Flexible(
                      child: Text(
                        property['address']!,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(fontSize: 11),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpec(IconData icon, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildFilterSheet(context),
    );
  }

  Widget _buildFilterSheet(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'Filters',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Bedrooms
                  Text(
                    'Bedrooms',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  _buildNumberSelector(['Any', '1', '2', '3', '4', '5+']),
                  const SizedBox(height: 24),

                  // Bathrooms
                  Text(
                    'Bathrooms',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  _buildNumberSelector(['Any', '1', '2', '3', '4', '5+']),
                  const SizedBox(height: 24),

                  // Price Range
                  Text(
                    'Price Range',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  _buildPriceChart(),
                  const SizedBox(height: 24),

                  // Property Type
                  Text(
                    'Property Type',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  _buildPropertyTypeToggles(),
                  const SizedBox(height: 32),

                  // Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            side: const BorderSide(color: AppColors.border),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Reset'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Show 12 Results'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNumberSelector(List<String> options) {
    return Row(
      children: options.map((option) {
        final isSelected = option == '3';
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.textPrimary
                  : AppColors.cardBackground,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected ? AppColors.textPrimary : AppColors.border,
                width: 1,
              ),
            ),
            child: Center(
              child: Text(
                option,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPriceChart() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: List.generate(20, (index) {
            final heights = [
              0.3,
              0.4,
              0.5,
              0.6,
              0.7,
              0.8,
              0.9,
              1.0,
              0.95,
              0.9,
              0.95,
              1.0,
              0.9,
              0.8,
              0.7,
              0.6,
              0.5,
              0.4,
              0.3,
              0.2,
            ];
            final isActive = index >= 7 && index <= 12;
            return Container(
              width: 12,
              height: 80 * heights[index],
              decoration: BoxDecoration(
                color: isActive ? AppColors.textPrimary : AppColors.border,
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildPriceLabel('\$50000'),
            _buildPriceLabel('\$94000', isActive: true),
            _buildPriceLabel('\$125000', isActive: true),
            _buildPriceLabel('\$200000'),
          ],
        ),
      ],
    );
  }

  Widget _buildPriceLabel(String price, {bool isActive = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isActive ? AppColors.textPrimary : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isActive ? AppColors.textPrimary : AppColors.border,
        ),
      ),
      child: Text(
        price,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: isActive ? Colors.white : AppColors.textSecondary,
        ),
      ),
    );
  }

  Widget _buildPropertyTypeToggles() {
    final types = [
      {'name': 'Single Family', 'active': true},
      {'name': 'Multi - Family', 'active': true},
      {'name': 'Townhouse', 'active': false},
      {'name': 'Condo', 'active': false},
      {'name': 'Loft/Land', 'active': false},
    ];

    return Column(
      children: types.map((type) {
        final isActive = type['active'] as bool;
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                type['name'] as String,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                width: 48,
                height: 28,
                decoration: BoxDecoration(
                  color: isActive ? AppColors.textPrimary : AppColors.border,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: AnimatedAlign(
                  duration: const Duration(milliseconds: 200),
                  alignment: isActive
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.all(3),
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
