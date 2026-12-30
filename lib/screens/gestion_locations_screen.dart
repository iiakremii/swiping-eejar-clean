import 'package:flutter/material.dart';
import 'package:swiping_eejar/screens/mes_matchings_content.dart';
import '../utils/app_colors.dart';
import 'add_listing_screen.dart';

/// GestionLocationsScreen displays a tabbed interface for managing properties and matchings.
/// The initialTab parameter determines which tab is shown first.
class GestionLocationsScreen extends StatefulWidget {
  final int initialTab;
  const GestionLocationsScreen({Key? key, this.initialTab = 0})
    : super(key: key);

  @override
  State<GestionLocationsScreen> createState() => _GestionLocationsScreenState();
}

class _GestionLocationsScreenState extends State<GestionLocationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedFilterIndex = 0;

  @override
  void initState() {
    super.initState();
    // TabController manages the state of the two tabs (Mes biens, Mes matchings)
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTab,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Image.asset(
                'assets/icons/eejar_logo.png',
                width: 60,
                height: 32,
              ),
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Gestion des locations',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: AppColors.gray900,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  indicatorColor: Colors.transparent,
                  labelColor: Colors.white,
                  unselectedLabelColor: AppColors.gray900,
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  overlayColor: MaterialStateProperty.all(Colors.transparent),
                  dividerColor: Colors.transparent,

                  tabs: const [
                    Tab(
                      child: Align(
                        alignment: Alignment.center,
                        child: Text('Mes biens'),
                      ),
                    ),
                    Tab(
                      child: Align(
                        alignment: Alignment.center,
                        child: Text('Mes matchings'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Divider between tabs and filters
            const Divider(color: AppColors.border, thickness: 1, height: 1),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _MesBiensContent(
                    selectedFilterIndex: _selectedFilterIndex,
                    onFilterChanged: (index) {
                      setState(() {
                        _selectedFilterIndex = index;
                      });
                    },
                  ),
                  
                  const MesMatchingsContent(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MesBiensContent extends StatelessWidget {
  final int selectedFilterIndex;
  final Function(int) onFilterChanged;

  const _MesBiensContent({
    required this.selectedFilterIndex,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Filter buttons
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            children: [
              _FilterButton(
                text: 'Les plus récents',
                isSelected: selectedFilterIndex == 0,
                onTap: () => onFilterChanged(0),
              ),
              const SizedBox(width: 8),
              _FilterButton(
                text: 'Disponibles',
                isSelected: selectedFilterIndex == 1,
                onTap: () => onFilterChanged(1),
              ),
              const SizedBox(width: 8),
              _FilterButton(
                text: 'Loués',
                isSelected: selectedFilterIndex == 2,
                onTap: () => onFilterChanged(2),
              ),
            ],
          ),
        ),
        // Property listings
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: [
              _PropertyCard(
                image: 'assets/images/house1.jpg', // Placeholder image
                price: '1 300 €/mois',
                title: 'Appartement spacieux',
                status: 'Loué',
                isRented: true,
                location: 'Aouina',
              ),
              const SizedBox(height: 12),
              _PropertyCard(
                image: 'assets/images/house2.jpg', // Placeholder image
                price: '1 200 €/mois',
                title: 'Appartement spacieux',
                status: 'Disponible',
                isRented: false,
                location: 'Aouina',
              ),
              const SizedBox(height: 12),
              _PropertyCard(
                image: 'assets/images/house3.jpg', // Placeholder image
                price: '1 200 €/mois',
                title: 'Appartement spacieux',
                status: 'Disponible',
                isRented: false,
                location: 'Aouina',
              ),
              const SizedBox(height: 16),
              // Voir plus button
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.cardBackground,
                ),
                child: const Center(
                  child: Text(
                    'Voir plus',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
        // Publier une annonce button
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddListingScreen(),
                ),
              );
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.gray900,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.add, color: AppColors.textLight, size: 20),
                  const SizedBox(width: 8),
                  const Text(
                    'Publier une annonce',
                    style: TextStyle(
                      color: AppColors.textLight,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FilterButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterButton({
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? AppColors.textLight : AppColors.textSecondary,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class _PropertyCard extends StatelessWidget {
  final String image;
  final String price;
  final String title;
  final String status;
  final bool isRented;
  final String location;

  const _PropertyCard({
    required this.image,
    required this.price,
    required this.title,
    required this.status,
    required this.isRented,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          // Property image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(image, width: 60, height: 60, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          // Property details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  price,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    isRented
                        ? Icon(
                          Icons.workspace_premium,
                          size: 14,
                          color: AppColors.accent,
                        )
                        : Icon(
                          Icons.circle,
                          size: 12,
                          color: AppColors.success,
                        ),
                    const SizedBox(width: 4),
                    Text(
                      status,
                      style: TextStyle(
                        color: isRented ? AppColors.accent : AppColors.success,
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Location and arrow
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: 14,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    location,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.border),
            ],
          ),
        ],
      ),
    );
  }
}
