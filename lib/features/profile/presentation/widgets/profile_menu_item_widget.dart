part of '../../profile.dart';

class ProfileMenuItemWidget extends StatelessWidget {
  final ProfileMenuEntity menu;
  final VoidCallback onTap;
  final bool isLoading;
  final EdgeInsetsGeometry? margin;

  const ProfileMenuItemWidget({
    super.key,
    required this.menu,
    required this.onTap,
    this.isLoading = false,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLogoutMenu = menu.id == 'logout';
    
    return Container(
      margin: margin ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _buildIconContainer(theme, isLogoutMenu),
                
                const SizedBox(width: 16),
                
                Expanded(
                  child: _buildMenuInfo(theme, isLogoutMenu),
                ),
                
                if (isLoading)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else if (menu.showChevron)
                  _buildChevron(theme),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIconContainer(ThemeData theme, bool isLogoutMenu) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: _getIconBackgroundColor(theme, isLogoutMenu),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        menu.icon,
        color: _getIconColor(theme, isLogoutMenu),
        size: 22,
      ),
    );
  }

  Widget _buildMenuInfo(ThemeData theme, bool isLogoutMenu) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          menu.title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: isLogoutMenu 
                ? Colors.red 
                : theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          menu.subtitle,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildChevron(ThemeData theme) {
    return Icon(
      Icons.chevron_right,
      color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
      size: 20,
    );
  }

  Color _getIconBackgroundColor(ThemeData theme, bool isLogoutMenu) {
    if (menu.iconColor != null) {
      return menu.iconColor!.withValues(alpha: 0.1);
    }
    
    if (isLogoutMenu) {
      return Colors.red.withValues(alpha: 0.1);
    }
    
    switch (menu.type) {
      case ProfileMenuType.account:
        return theme.colorScheme.primary.withValues(alpha: 0.1);
      case ProfileMenuType.support:
        return Colors.orange.withValues(alpha: 0.1);
      case ProfileMenuType.about:
        return theme.colorScheme.secondary.withValues(alpha: 0.1);
      case ProfileMenuType.action:
        return Colors.red.withValues(alpha: 0.1);
      }
  }

  Color _getIconColor(ThemeData theme, bool isLogoutMenu) {
    if (menu.iconColor != null) {
      return menu.iconColor!;
    }
    
    if (isLogoutMenu) {
      return Colors.red;
    }
    
    switch (menu.type) {
      case ProfileMenuType.account:
        return theme.colorScheme.primary;
      case ProfileMenuType.support:
        return Colors.orange;
      case ProfileMenuType.about:
        return theme.colorScheme.secondary;
      case ProfileMenuType.action:
        return Colors.red;
      }
  }
}

class ProfileMenuItemWithBadgeWidget extends StatelessWidget {
  final ProfileMenuEntity menu;
  final VoidCallback onTap;
  final String badgeText;
  final Color? badgeColor;
  final bool isLoading;

  const ProfileMenuItemWithBadgeWidget({
    super.key,
    required this.menu,
    required this.onTap,
    required this.badgeText,
    this.badgeColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ProfileMenuItemWidget(
          menu: menu,
          onTap: onTap,
          isLoading: isLoading,
        ),
        if (badgeText.isNotEmpty)
          Positioned(
            top: 8,
            right: 24,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: badgeColor ?? Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                badgeText,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class ProfileMenuItemWithSwitchWidget extends StatelessWidget {
  final ProfileMenuEntity menu;
  final bool switchValue;
  final ValueChanged<bool> onSwitchChanged;
  final bool isLoading;

  const ProfileMenuItemWithSwitchWidget({
    super.key,
    required this.menu,
    required this.switchValue,
    required this.onSwitchChanged,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                menu.icon,
                color: theme.colorScheme.primary,
                size: 22,
              ),
            ),
            
            const SizedBox(width: 16),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    menu.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    menu.subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
            
            Switch(
              value: switchValue,
              onChanged: isLoading ? null : onSwitchChanged,
            ),
          ],
        ),
      ),
    );
  }
}