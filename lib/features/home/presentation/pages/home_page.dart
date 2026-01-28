part of '../../home.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading) {
            return const Center(
              child: LoadingWidget(message: 'Memuat data beranda...'),
            );
          }

          return RefreshIndicator(
            onRefresh: controller.refreshData,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeaderWidget(
                    namaDepan: controller.user?.namaDepan ?? 'User',
                    profileImage: controller.user?.profileImage,
                    hasNotification: controller.hasNotification,
                    onProfileTap: controller.onProfileTap,
                    onNotificationTap: controller.clearNotification,
                  ),

                  Container(
                    width: double.infinity,
                    height: 200,
                    margin: const EdgeInsets.symmetric(
                      horizontal: AppConstants.defaultMargin,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.warning,
                      borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                    ),
                    child: CarouselWidget(
                      items: controller.carouselItems,
                      onItemTap: controller.onCarouselTap,
                    ),
                  ),

                  if (controller.user != null)
                    Transform.translate(
                      offset: const Offset(0, -30),
                      child: UserInfoCardWidget(
                        user: controller.user!,
                      ),
                    ),

                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: MainMenuGridWidget(
                      menuItems: controller.menuItems,
                      onMenuItemTap: controller.onMenuItemTap,
                    ),
                  ),

                  const SizedBox(height: 32),

                  if (controller.events.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.defaultPadding,
                      ),
                      child: Text(
                        StringConstants.events,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...controller.events.map(
                      (event) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: EventCardWidget(
                          event: event,
                          onTap: () => controller.onEventTap(event),
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 32),

                  if (controller.news.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.defaultPadding,
                      ),
                      child: Text(
                        'News',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...controller.news.map(
                      (news) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: NewsCardWidget(
                          news: news,
                          onTap: () => controller.onNewsTap(news),
                        ),
                      ),
                    ),
                  ],

                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}