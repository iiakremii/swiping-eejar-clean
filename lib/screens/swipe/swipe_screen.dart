import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:swiping_eejar/screens/settings_screen.dart';
import 'dart:math' as math;

import '../../models/user_profile.dart';
import '../../utils/app_colors.dart';

import '../../widgets/navigation/bottom_nav_bar.dart';
import '../../widgets/swipe/swipeable_card.dart';
import '../../data/mock_profiles.dart';
import '../../widgets/swipe/empty_state.dart';
import '../../widgets/swipe/action_buttons.dart';
import '../profile_screen.dart';
import '../gestion_locations_screen.dart';

// HomeScreen manages the main navigation and bottom navigation bar for the app.
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 2; // Default to SwipeScreen (index 2)

  /// Returns the screen widget for the given bottom navigation index.
  /// Keeps navigation logic centralized.
  Widget _getScreenForIndex(int index) {
    switch (index) {
      case 0:
        return const GestionLocationsScreen(initialTab: 0); // Home: Mes biens
      case 1:
        return const ProfileScreen(); // Profile
      case 2:
        return const SwipeScreen(); // Swipe
      case 3:
        return const GestionLocationsScreen(
          initialTab: 1,
        ); // Match: Mes matchings
      case 4:
        return const SettingsScreen(); // Setting: Settings
      default:
        return const SwipeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getScreenForIndex(_selectedIndex),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}

/// SwipeScreen displays a stack of user profiles that can be swiped left (dislike), right (like), or rewound.
/// Handles swipe actions, animations, and a tutorial overlay for new users.
class SwipeScreen extends StatefulWidget {
  const SwipeScreen({super.key});

  @override
  State<SwipeScreen> createState() => _SwipeScreenState();
}

class _SwipeScreenState extends State<SwipeScreen>
    with TickerProviderStateMixin {
  final GlobalKey<ScaffoldMessengerState> _scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();
  List<UserProfile> _profiles = [];
  final List<UserProfile> _recentlyRemovedProfiles = [];
  bool _isLoading = true;
  late AnimationController _buttonController;
  bool _isAnimating = false;
  bool _shouldAnimateLeft = false;
  bool _shouldAnimateRight = false;

  int _tutorialStep = 0; // 0 = show tutorial, 1 = hide tutorial

  @override
  void initState() {
    super.initState();
    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _loadProfiles();
    _tutorialStep = 0;
  }

  @override
  void dispose() {
    _buttonController.dispose();
    super.dispose();
  }

  /// Loads mock user profiles into the swipe stack.
  Future<void> _loadProfiles() async {
    setState(() {
      _profiles =
          mockProfiles.map((json) => UserProfile.fromJson(json)).toList();
      _isLoading = false;
    });
  }

  /// Handles swipe left (dislike) action for the top card.
  /// Adds the profile to the recently removed list for possible rewind.
  void _onSwipeLeft() {
    if (_profiles.isNotEmpty) {
      _recentlyRemovedProfiles.add(_profiles[0]);
      if (_recentlyRemovedProfiles.length > 10) {
        _recentlyRemovedProfiles.removeAt(0);
      }
    }
    setState(() {
      if (_profiles.isNotEmpty) {
        _profiles.removeAt(0);
      }
      _isAnimating = false;
      _shouldAnimateLeft = false;
      _shouldAnimateRight = false;
    });
    _showSwipeMessage(
      'Passed',
      'assets/icons/dislike_icon.png',
      AppColors.dislikeColor,
    );
  }

  /// Handles swipe right (like) action for the top card.
  /// Adds the profile to the recently removed list for possible rewind.
  void _onSwipeRight() {
    if (_profiles.isNotEmpty) {
      _recentlyRemovedProfiles.add(_profiles[0]);
      if (_recentlyRemovedProfiles.length > 10) {
        _recentlyRemovedProfiles.removeAt(0);
      }
    }
    setState(() {
      if (_profiles.isNotEmpty) {
        _profiles.removeAt(0);
      }
      _isAnimating = false;
      _shouldAnimateLeft = false;
      _shouldAnimateRight = false;
    });
    _showSwipeMessage(
      'Liked',
      'assets/icons/like_icon.png',
      AppColors.likeColor,
    );
  }

  /// Shows a floating message (snackbar) for swipe actions.
  void _showSwipeMessage(String message, String iconPath, Color color) {
    _scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(iconPath, width: 20, height: 20, color: Colors.white),
            const SizedBox(width: 8),
            Text(message, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
        backgroundColor: color,
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  /// Triggers the dislike animation and swipe for the top card.
  void _onDislikePressed() {
    if (_profiles.isEmpty || _isAnimating) return;
    _buttonController.forward().then((_) {
      _buttonController.reverse();
      _triggerButtonSwipe(false);
    });
  }

  /// Triggers the like animation and swipe for the top card.
  void _onLikePressed() {
    if (_profiles.isEmpty || _isAnimating) return;
    _buttonController.forward().then((_) {
      _buttonController.reverse();
      _triggerButtonSwipe(true);
    });
  }

  /// Rewinds the last swipe action, restoring the most recently removed profile.
  void _onRewindPressed() {
    if (_recentlyRemovedProfiles.isEmpty || _isAnimating) return;

    _buttonController.forward().then((_) {
      _buttonController.reverse();
      HapticFeedback.mediumImpact();

      setState(() {
        final lastProfile = _recentlyRemovedProfiles.removeLast();
        _profiles.insert(0, lastProfile);
      });

      _showSwipeMessage(
        'Rewound',
        'assets/icons/rewind_icon.png',
        AppColors.rewindColor,
      );
    });
  }

  /// Triggers the swipe animation for the top card (left or right).
  /// Card removal is handled in the swipe callbacks after animation.
  void _triggerButtonSwipe(bool isLike) {
    if (_isAnimating) return;
    _isAnimating = true;
    HapticFeedback.lightImpact();

    setState(() {
      if (isLike) {
        _shouldAnimateRight = true;
        _shouldAnimateLeft = false;
      } else {
        _shouldAnimateLeft = true;
        _shouldAnimateRight = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldMessenger(
      key: _scaffoldMessengerKey,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Row(
            children: [
              Image.asset('assets/icons/eejar_logo.png',
               width: 60, height: 32),
              const SizedBox(width: 8),
            ],
          ),
          centerTitle: false,
          actions: [
            IconButton(
              icon: Image.asset(
                'assets/icons/filter_icon.png',
                width: 84,
                height: 24,
                color: AppColors.textSecondary,
              ),
              onPressed: () {
                // TODO: Add filter functionality here
              },
            ),
          ],
        ),
        body: Stack(
          children: [
            _isLoading
                ? const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.primary,
                    ),
                  ),
                )
                : _profiles.isEmpty
                ? EmptyState(onReload: _loadProfiles)
                : Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: _buildCardStack(),
                ),
            // Multi-step tutorial overlay for new users
            if (_tutorialStep == 0)
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    setState(() {
                      _tutorialStep = 1;
                    });
                  },
                  child: Container(
                    color: Colors.black.withOpacity(0.7),
                    child: Stack(
                      children: [
                        Center(
                          child: Image.asset(
                            'assets/images/tutorial_frame.png',
                            fit: BoxFit.contain,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                        // Animated swipe left (left center)
                        Positioned(
                          left: 90,
                          top: MediaQuery.of(context).size.height * 0.07,
                          child: SizedBox(
                            width: 60,
                            height: 60,
                            child: _SwipeLeftAnimation(),
                          ),
                        ),
                        // Animated swipe right (right center)
                        Positioned(
                          right: 90,
                          top: MediaQuery.of(context).size.height * 0.07,
                          child: SizedBox(
                            width: 60,
                            height: 60,
                            child: _SwipeRightAnimation(),
                          ),
                        ),
                        // Animated scroll up (center top)
                        Positioned(
                          left: MediaQuery.of(context).size.width / 2 - 30,
                          top: 650,
                          child: SizedBox(
                            width: 60,
                            height: 60,
                            child: _ScrollUpAnimation(),
                          ),
                        ),
                        // Close button (top right)
                        Positioned(
                          top: 10, // moved closer to the top
                          right: 20,
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _tutorialStep = 1;
                              });
                            },
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(
                                  0.12,
                                ), // less bright
                                border: Border.all(
                                  color: Colors.white.withOpacity(
                                    0.18,
                                  ), // less bright
                                  width: 1,
                                ),
                              ),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Builds the stack of swipeable cards, showing up to 3 at a time.
  /// Only the top card is interactive.
  Widget _buildCardStack() {
    return Container(
      padding: const EdgeInsets.only(bottom: 10),
      child: Stack(
        children: [
          for (int i = math.min(_profiles.length - 1, 2); i >= 0; i--)
            SwipeableCard(
              key: ValueKey(_profiles[i].id),
              profile: _profiles[i],
              isTop: i == 0,
              onSwipeLeft: i == 0 ? _onSwipeLeft : null,
              onSwipeRight: i == 0 ? _onSwipeRight : null,
              shouldAnimateLeft: i == 0 ? _shouldAnimateLeft : false,
              shouldAnimateRight: i == 0 ? _shouldAnimateRight : false,
              actionButtons: ActionButtons(
                onDislike: _onDislikePressed,
                onLike: _onLikePressed,
                onRewind: _onRewindPressed,
                isRewindEnabled: _recentlyRemovedProfiles.isNotEmpty,
              ),
            ),
        ],
      ),
    );
  }
}

/// Animated icon for swipe left tutorial cue.
class _SwipeLeftAnimation extends StatefulWidget {
  @override
  State<_SwipeLeftAnimation> createState() => _SwipeLeftAnimationState();
}

class _SwipeLeftAnimationState extends State<_SwipeLeftAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _offsetAnim;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _offsetAnim = Tween<double>(
      begin: 0,
      end: -40,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_offsetAnim.value, 0),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.03),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(0.03),
                  blurRadius: 24,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: Icon(Icons.swipe_left, color: Colors.white, size: 48),
          ),
        );
      },
    );
  }
}

/// Animated icon for swipe right tutorial cue.
class _SwipeRightAnimation extends StatefulWidget {
  @override
  State<_SwipeRightAnimation> createState() => _SwipeRightAnimationState();
}

class _SwipeRightAnimationState extends State<_SwipeRightAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _offsetAnim;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _offsetAnim = Tween<double>(
      begin: 0,
      end: 40,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_offsetAnim.value, 0),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.03),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(0.01),
                  blurRadius: 24,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: Icon(Icons.swipe_right, color: Colors.white, size: 48),
          ),
        );
      },
    );
  }
}

/// Animated icon for scroll up tutorial cue.
class _ScrollUpAnimation extends StatefulWidget {
  @override
  State<_ScrollUpAnimation> createState() => _ScrollUpAnimationState();
}

class _ScrollUpAnimationState extends State<_ScrollUpAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _offsetAnim;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _offsetAnim = Tween<double>(
      begin: 0,
      end: -30,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _offsetAnim.value),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.03), // less bright
                  blurRadius: 7, // less blur
                  spreadRadius: 1,
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(0.03), // less bright
                  blurRadius: 14, // less blur
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Icon(Icons.keyboard_arrow_up, color: Colors.white, size: 48),
          ),
        );
      },
    );
  }
}
