import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_dimensions.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onFilterTap;
  final VoidCallback? onAddItemTap;
  
  const AppBarWidget({
    super.key,
    this.onFilterTap,
    this.onAddItemTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimensions.appBarHeight,
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.appBarPadding,
        vertical: 8,
      ),
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(
          bottom: BorderSide(
            color: AppColors.divider,
            width: 1,
          ),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isSmallScreen = constraints.maxWidth < 1200;
          
          return Row(
            children: [
              // Logo
              Text(
                'logo',
                style: AppTextStyles.logo,
              ),
              const Spacer(),
              
              // Navigation items (hide on small screens)
              if (!isSmallScreen) ...[
                _buildNavigationItem('Items', isSelected: true),
                const SizedBox(width: 16),
                _buildNavigationItem('Pricing'),
                const SizedBox(width: 16),
                _buildNavigationItem('Info'),
                const SizedBox(width: 16),
                _buildNavigationItem('Tasks'),
                const SizedBox(width: 16),
                _buildNavigationItem('Analytics'),
              ],

              // vertical divider
              Container(
                width: 1,
                height: 24,
                color: AppColors.divider,
                margin: const EdgeInsets.symmetric(horizontal: 16),
              ),
              
              // Action buttons
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.settings,
                  color: AppColors.primaryText,
                  size: AppDimensions.iconSize,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: AppColors.primaryText,
                  size: AppDimensions.iconSize,
                ),
              ),
              
              // User profile (simplified on small screens)
              if (isSmallScreen) ...[
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop&crop=face",
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: AppColors.accent,
                        child: const Icon(
                          Icons.person,
                          color: AppColors.primaryText,
                          size: 20,
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: AppColors.accent,
                        child: const Icon(
                          Icons.person,
                          color: AppColors.primaryText,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              ] else ...[
                Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop&crop=face",
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: AppColors.accent,
                            child: const Icon(
                              Icons.person,
                              color: AppColors.primaryText,
                              size: 20,
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: AppColors.accent,
                            child: const Icon(
                              Icons.person,
                              color: AppColors.primaryText,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'John Doe',
                      style: TextStyle(
                        color: AppColors.primaryText,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.primaryText,
                      size: 16,
                    ),
                  ],
                ),
              ],
            ],
          );
        },
      ),
    );
  }
  
  Widget _buildNavigationItem(String text, {bool isSelected = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          text,
          style: AppTextStyles.navigation.copyWith(
            color: isSelected ? AppColors.accent : AppColors.primaryText,
          ),
        ),
        if (isSelected)
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 2,
            width: text.length * 8.0,
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(1),
            ),
          ),
      ],
    );
  }
  
  @override
  Size get preferredSize => const Size.fromHeight(AppDimensions.appBarHeight);
}
