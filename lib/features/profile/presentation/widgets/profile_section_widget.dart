part of '../../profile.dart';

class ProfileSectionWidget extends StatelessWidget {
  final String title;
  final List<ProfileMenuEntity> menuItems;
  final Function(ProfileMenuEntity) onMenuTap;
  final bool showDivider;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  const ProfileSectionWidget({
    super.key,
    required this.title,
    required this.menuItems,
    required this.onMenuTap,
    this.showDivider = true,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    if (menuItems.isEmpty) return const SizedBox.shrink();
    
    return Container(
      margin: margin,
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle(theme),
          
          ...menuItems.map(
            (menu) => ProfileMenuItemWidget(
              menu: menu,
              onTap: () => onMenuTap(menu),
            ),
          ),
          
          const SizedBox(height: 16),
          
          if (showDivider && menuItems.isNotEmpty)
            _buildDivider(theme),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(
        title.toUpperCase(),
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildDivider(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            theme.colorScheme.onSurface.withValues(alpha: 0.1),
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}

class ProfileSectionWithActionWidget extends StatelessWidget {
  final String title;
  final List<ProfileMenuEntity> menuItems;
  final Function(ProfileMenuEntity) onMenuTap;
  final String? actionText;
  final VoidCallback? onActionTap;
  final Widget? customAction;

  const ProfileSectionWithActionWidget({
    super.key,
    required this.title,
    required this.menuItems,
    required this.onMenuTap,
    this.actionText,
    this.onActionTap,
    this.customAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    if (menuItems.isEmpty) return const SizedBox.shrink();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title.toUpperCase(),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              if (customAction != null)
                customAction!
              else if (actionText != null && onActionTap != null)
                TextButton(
                  onPressed: onActionTap,
                  child: Text(
                    actionText!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
        
        ...menuItems.map(
          (menu) => ProfileMenuItemWidget(
            menu: menu,
            onTap: () => onMenuTap(menu),
          ),
        ),
        
        const SizedBox(height: 16),
      ],
    );
  }
}

class ProfileSectionCardWidget extends StatelessWidget {
  final String title;
  final List<ProfileMenuEntity> menuItems;
  final Function(ProfileMenuEntity) onMenuTap;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;

  const ProfileSectionCardWidget({
    super.key,
    required this.title,
    required this.menuItems,
    required this.onMenuTap,
    this.margin,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    if (menuItems.isEmpty) return const SizedBox.shrink();
    
    return Container(
      margin: margin ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor ?? theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
          
          ...menuItems.asMap().entries.map(
            (entry) => ProfileMenuItemWidget(
              menu: entry.value,
              onTap: () => onMenuTap(entry.value),
              margin: EdgeInsets.fromLTRB(
                12,
                4,
                12,
                entry.key == menuItems.length - 1 ? 16 : 4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileExpandableSectionWidget extends StatefulWidget {
  final String title;
  final List<ProfileMenuEntity> menuItems;
  final Function(ProfileMenuEntity) onMenuTap;
  final bool initiallyExpanded;
  final Widget? leading;
  final Widget? trailing;

  const ProfileExpandableSectionWidget({
    super.key,
    required this.title,
    required this.menuItems,
    required this.onMenuTap,
    this.initiallyExpanded = true,
    this.leading,
    this.trailing,
  });

  @override
  State<ProfileExpandableSectionWidget> createState() => _ProfileExpandableSectionWidgetState();
}

class _ProfileExpandableSectionWidgetState extends State<ProfileExpandableSectionWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;
  bool _isExpanded = true;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    
    if (_isExpanded) {
      _animationController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    if (widget.menuItems.isEmpty) return const SizedBox.shrink();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _toggleExpansion,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  if (widget.leading != null) ...[
                    widget.leading!,
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Text(
                      widget.title.toUpperCase(),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  if (widget.trailing != null)
                    widget.trailing!
                  else
                    AnimatedRotation(
                      turns: _isExpanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 300),
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        
        SizeTransition(
          sizeFactor: _expandAnimation,
          child: Column(
            children: widget.menuItems.map(
              (menu) => FadeTransition(
                opacity: _expandAnimation,
                child: ProfileMenuItemWidget(
                  menu: menu,
                  onTap: () => widget.onMenuTap(menu),
                ),
              ),
            ).toList(),
          ),
        ),
        
        const SizedBox(height: 16),
      ],
    );
  }
}

class ProfileSectionConfig {
  final String title;
  final List<ProfileMenuEntity> menuItems;
  final bool showDivider;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  const ProfileSectionConfig({
    required this.title,
    required this.menuItems,
    this.showDivider = true,
    this.backgroundColor,
    this.padding,
    this.margin,
  });
}