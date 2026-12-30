import 'package:flutter/material.dart';

import '../../models/user_profile.dart';
import '../../utils/app_colors.dart';
import 'profile_badge.dart';
import 'info_tag.dart';
import 'profile_interest_tag.dart';


class SwipeableCard extends StatefulWidget {
  final UserProfile profile;
  final bool isTop;
  final VoidCallback? onSwipeLeft;
  final VoidCallback? onSwipeRight;
  final VoidCallback? onTap;
  final bool shouldAnimateLeft;
  final bool shouldAnimateRight;
  final Widget actionButtons;
  final double? imageHeight;

  const SwipeableCard({
    super.key,
    required this.profile,
    required this.isTop,
    this.onSwipeLeft,
    this.onSwipeRight,
    this.onTap,
    this.shouldAnimateLeft = false,
    this.shouldAnimateRight = false,
    required this.actionButtons,
    this.imageHeight,
  });

  @override
  State<SwipeableCard> createState() => _SwipeableCardState();
}

class _SwipeableCardState extends State<SwipeableCard>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _fadeController;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  Offset _dragOffset = Offset.zero;
  double _dragRotation = 0.0;
  bool _isDragging = false;
  final ScrollController _scrollController = ScrollController();



  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(2.0, 0.0),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 0.3,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: widget.isTop ? 1.0 : 0.95,
      end: widget.isTop ? 1.0 : 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: widget.isTop ? 1.0 : 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    ));

    if (!widget.isTop) {
      _fadeController.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _fadeController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant SwipeableCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isTop && !_controller.isAnimating) {
      if (!oldWidget.shouldAnimateLeft && widget.shouldAnimateLeft) {
        // Set up for left swipe
        _offsetAnimation = Tween<Offset>(
          begin: Offset.zero,
          end: const Offset(-2.0, 0.0),
        ).animate(CurvedAnimation(
          parent: _controller,
          curve: Curves.easeOut,
        ));
        _rotationAnimation = Tween<double>(
          begin: 0.0,
          end: -0.3,
        ).animate(CurvedAnimation(
          parent: _controller,
          curve: Curves.easeOut,
        ));
        _controller.forward().then((_) {
          widget.onSwipeLeft?.call();
          _controller.reset();
        });
      } else if (!oldWidget.shouldAnimateRight && widget.shouldAnimateRight) {
        // Set up for right swipe
        _offsetAnimation = Tween<Offset>(
          begin: Offset.zero,
          end: const Offset(2.0, 0.0),
        ).animate(CurvedAnimation(
          parent: _controller,
          curve: Curves.easeOut,
        ));
        _rotationAnimation = Tween<double>(
          begin: 0.0,
          end: 0.3,
        ).animate(CurvedAnimation(
          parent: _controller,
          curve: Curves.easeOut,
        ));
        _controller.forward().then((_) {
          widget.onSwipeRight?.call();
          _controller.reset();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return AnimatedBuilder(
      animation: Listenable.merge([_controller, _fadeController]),
      builder: (context, child) {
        final offset = (widget.shouldAnimateLeft || widget.shouldAnimateRight)
            ? _offsetAnimation.value
            : _dragOffset;
        final rotation = (widget.shouldAnimateLeft || widget.shouldAnimateRight)
            ? _rotationAnimation.value
            : _dragRotation;

        final double imageHeight = widget.imageHeight ?? (screenSize.height -230);

        return Transform.translate(
          offset: Offset(
            offset.dx * screenSize.width,
            0,
          ),
          child: Transform.rotate(
            angle: rotation,
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: Opacity(
                opacity: _fadeAnimation.value,
                child: GestureDetector(
                  onPanStart: _onPanStart,
                  onPanUpdate: _onPanUpdate,
                  onPanEnd: _onPanEnd,
                  onTap: widget.onTap,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    height: screenSize.height - 0,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.shadowColor,
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Material(
                        color: Colors.transparent,
                        child: SingleChildScrollView(
                          controller: _scrollController,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Container(
                                height: imageHeight,
                                width: double.infinity,
                                child: Stack(
                                  children: [
                                    // Image
                                    Positioned.fill(
                                      child: Image.asset(
                                        widget.profile.imagePath,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            color: Colors.grey[300],
                                            child: const Icon(
                                              Icons.person,
                                              size: 80,
                                              color: Colors.grey,
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    // Black gradient overlay
                                    Positioned.fill(
                                      child: Container(
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors: [
                                              Colors.transparent,
                                              Colors.black87,
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Name, age, badges, info tags - FIXED POSITIONING
                                    Positioned(
                                      left: 20,
                                      right: 20,
                                      bottom: 40,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          // Name and age
                                          Row(
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  widget.profile.name ?? '',
                                                  style: const TextStyle(
                                                    fontSize: 28,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                    shadows: [
                                                      Shadow(
                                                        offset: Offset(0, 1),
                                                        blurRadius: 3,
                                                        color: Colors.black54,
                                                      ),
                                                    ],
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                              if (widget.profile.age != null) ...[
                                                const SizedBox(width: 8),
                                                Text(
                                                  ', ${widget.profile.age}',
                                                  style: const TextStyle(
                                                    fontSize: 26,
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                          const SizedBox(height: 16),

                                          // Badges
                                          Row(
                                            children: [
                                              ProfileBadge(text: 'Employé', color: Colors.redAccent),
                                              const SizedBox(width: 8),
                                              ProfileBadge(text: 'Célibataire', color: Colors.redAccent),
                                            ],
                                          ),
                                          const SizedBox(height: 16),

                                          // Info tags
                                          Wrap(
                                            spacing: 8,
                                            runSpacing: 8,
                                            children: [
                                              InfoTag(icon: Icons.search, text: 'Cherche à aouina'),
                                              InfoTag(icon: Icons.calendar_today, text: 'Location de 6 mois'),
                                              InfoTag(icon: Icons.airplanemode_active, text: 'Souhaite déménager en Avril'),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Swipe overlay (keep this logic)
                                    if (_isDragging)
                                      Positioned.fill(
                                        child: Container(
                                          color: _getOverlayColor(),
                                          child: Center(
                                            child: _getOverlayIcon(),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              // Details section (revealed on scroll)
                              Container(
                                color: Colors.white,
                                width: double.infinity,
                                padding: const EdgeInsets.fromLTRB(20, 20, 20, 1),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (widget.profile.bio != null && widget.profile.bio!.isNotEmpty)
                                      Text(
                                        widget.profile.bio,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black87,
                                          height: 1.5,
                                        ),
                                      ),
                                    const SizedBox(height: 16),
                                    if (widget.profile.interests?.isNotEmpty == true) ...[
                                      const Text(
                                        'Intérêts',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 8,
                                        children: widget.profile.interests!.map((interest) {
                                          return ProfileInterestTag(interest: interest);
                                        }).toList(),
                                      ),
                                    ],
                                    // Action buttons at the bottom of the card
                                    const SizedBox(height: 8),
                                    widget.actionButtons,
                                    const SizedBox(height: 50),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _onPanStart(DragStartDetails details) {
    if (!widget.isTop) return;
    _isDragging = true;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (!widget.isTop) return;

    setState(() {
      // Update only horizontal drag offset
      _dragOffset += Offset(
        details.delta.dx / 300,
        0, // Remove vertical movement
      );
      _dragRotation = _dragOffset.dx * 0.3;
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (!widget.isTop) return;

    _isDragging = false;

    // Check for horizontal swipes only
    if (_dragOffset.dx.abs() > 0.3) {
      if (_dragOffset.dx > 0) {
        widget.onSwipeRight?.call();
      } else {
        widget.onSwipeLeft?.call();
      }
    } else {
      setState(() {
        _dragOffset = Offset.zero;
        _dragRotation = 0.0;
      });
    }
  }

  // Swipe overlay color logic: green for like (right), red for dislike (left)
  Color _getOverlayColor() {
    if (_dragOffset.dx > 0.1) {
      return Colors.green.withOpacity(0.3);
    } else if (_dragOffset.dx < -0.1) {
      return Colors.red.withOpacity(0.3);
    }
    return Colors.transparent;
  }

  Widget _getOverlayIcon() {
    if (_dragOffset.dx > 0.1) {
      return const Icon(Icons.favorite, color: Colors.green, size: 100);
    } else if (_dragOffset.dx < -0.1) {
      return const Icon(Icons.close, color: Colors.red, size: 100);
    }
    return const SizedBox();
  }
}