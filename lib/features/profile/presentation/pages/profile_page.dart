part of '../../profile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return GetBuilder<ProfileController>(
      builder: (controller) => Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Profile'),
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: controller.refreshProfile,
            ),
          ],
        ),
        body: Obx(() => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: controller.refreshProfile,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      Obx(() => ProfileHeaderWidget(
                        userName: controller.userName.value,
                        userEmail: controller.userEmail.value,
                        userPhotoUrl: controller.userPhotoUrl.value,
                      )),
                      
                      const SizedBox(height: 8),
                      
                      ProfileSectionWidget(
                        title: 'Account',
                        menuItems: controller.getMenusByType(ProfileMenuType.account),
                        onMenuTap: controller.onMenuTap,
                      ),
                      
                      ProfileSectionWidget(
                        title: 'Support',
                        menuItems: controller.getMenusByType(ProfileMenuType.support),
                        onMenuTap: controller.onMenuTap,
                      ),
                      
                      ProfileSectionWidget(
                        title: 'About',
                        menuItems: controller.getMenusByType(ProfileMenuType.about),
                        onMenuTap: controller.onMenuTap,
                      ),
                      
                      ProfileSectionWidget(
                        title: 'Actions',
                        menuItems: controller.getMenusByType(ProfileMenuType.action),
                        onMenuTap: controller.onMenuTap,
                      ),
                      
                      Obx(() => Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          'Version ${controller.appVersion.value}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                          ),
                        ),
                      )),
                      
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
        ),
      ),
    );
  }
}