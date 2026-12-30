import 'package:flutter/material.dart';
import 'package:swiping_eejar/screens/ProfileDetailScreen.dart';
import '../utils/app_colors.dart';

/// MesMatchingsContent displays the matching screen with matched profiles
class MesMatchingsContent extends StatefulWidget {
  const MesMatchingsContent({Key? key}) : super(key: key);

  @override
  State<MesMatchingsContent> createState() => _MesMatchingsContentState();
}

class _MesMatchingsContentState extends State<MesMatchingsContent> {
  int _selectedFilterIndex = 0;
  final List<String> _filterOptions = [
    'Locataires Sélectionnés',
    'Les plus récents',
    'Disponibles',
    'En attente',
    'Validés',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header description
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Retrouvez ici vos locataires matchés. Leurs contacts sont accessibles uniquement pour faciliter votre mise en relation.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
              // Search bar - clickable
              GestureDetector(
                onTap: () {
                  // Handle search tap
                  print('Search tapped');
                  // You can add navigation to search screen or show search dialog
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.inputBackground,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.search,
                        color: AppColors.textSecondary,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Recherchez un dossier locatif',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // Filter tabs - scrollable and clickable
        SizedBox(
          height: 40,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            scrollDirection: Axis.horizontal,
            itemCount: _filterOptions.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(
                  right: index == _filterOptions.length - 1 ? 0 : 12,
                ),
                child: _FilterTab(
                  text: _filterOptions[index],
                  isSelected: _selectedFilterIndex == index,
                  onTap: () {
                    setState(() {
                      _selectedFilterIndex = index;
                    });
                    print('Filter selected: ${_filterOptions[index]}');
                  },
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 16),

        // Matched profiles list
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: [
              _MatchCard(
                profileImage: 'assets/images/profile1.jpg',
                name: 'Med Malek',
                status: 'Locataire matché',
                location: 'Aouina',
                isMatched: true,
                onPhoneTap: () {
                  print('Phone tapped for Med Malek');
                  // Handle phone call
                },
                onArrowTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder:
                          (context) => ProfileDetailScreen(
                            profileImage: 'assets/images/profile1.jpg',
                            name: 'Med Malek',
                            location: 'Aouina',
                            status: 'Locataire matché',
                          ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              _MatchCard(
                profileImage: 'assets/images/profile2.jpg',
                name: 'Med Malek',
                status: 'Locataire matché',
                location: 'Aouina',
                isMatched: true,
                onPhoneTap: () {
                  print('Phone tapped for Med Malek');
                  // Handle phone call
                },
                onArrowTap: () {
                  print('Arrow tapped for Med Malek');
                  // Handle navigation to profile details
                },
              ),
              const SizedBox(height: 12),
              _MatchCard(
                profileImage: 'assets/images/profile1.jpg',
                name: 'Med Malek',
                status: 'Locataire matché',
                location: 'Aouina',
                isMatched: true,
                onPhoneTap: () {
                  print('Phone tapped for Med Malek');
                  // Handle phone call
                },
                onArrowTap: () {
                  print('Arrow tapped for Med Malek');
                  // Handle navigation to profile details
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }
}

class _FilterTab extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterTab({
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

class _MatchCard extends StatelessWidget {
  final String profileImage;
  final String name;
  final String status;
  final String location;
  final bool isMatched;
  final VoidCallback onPhoneTap;
  final VoidCallback onArrowTap;

  const _MatchCard({
    required this.profileImage,
    required this.name,
    required this.status,
    required this.location,
    required this.isMatched,
    required this.onPhoneTap,
    required this.onArrowTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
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
          // Profile image - rectangular
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              profileImage,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 16),

          // Profile details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                const SizedBox(height: 4),
                Text(
                  name,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.verified, size: 14, color: AppColors.success),
                    const SizedBox(width: 4),
                    Text(
                      status,
                      style: const TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Action buttons - Phone and Arrow
          Row(
            children: [
              GestureDetector(
                onTap: onPhoneTap,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.success,
                    borderRadius: BorderRadius.circular(
                      8,
                    ), // Square with rounded corners
                  ),
                  child: const Icon(Icons.phone, color: Colors.white, size: 18),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: onArrowTap,
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
