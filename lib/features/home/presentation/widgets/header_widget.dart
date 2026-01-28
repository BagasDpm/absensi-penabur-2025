part of '../../home.dart';

class HeaderWidget extends StatelessWidget {
  final String namaDepan;
  final String? profileImage;
  final bool hasNotification;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationTap;

  const HeaderWidget({
    super.key,
    required this.namaDepan,
    this.profileImage,
    this.hasNotification = false,
    this.onProfileTap,
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Halo, $namaDepan',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          GestureDetector(
            onTap: onProfileTap,
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.primary,
                  backgroundImage: profileImage != null && profileImage!.isNotEmpty
                      ? NetworkImage(profileImage!)
                      : null,
                  child: profileImage == null || profileImage!.isEmpty
                      ? const Icon(
                          Icons.person_outline,
                          color: Colors.white,
                          size: 24,
                        )
                      : null,
                ),
                if (hasNotification)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: GestureDetector(
                      onTap: onNotificationTap,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          color: AppColors.error,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}