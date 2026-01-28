part of '../../auth.dart';

class LoginPage extends GetView<AuthController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            const LoginHeaderWidget(),
            
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.06),
                    const LoginCarouselWidget(),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                  ],
                ),
              ),
            ),
            
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppConstants.defaultPadding * 2, 
                AppConstants.defaultPadding,
                AppConstants.defaultPadding * 2, 
                80
              ),
              child: Column(
                children: [
                  Obx(() => CustomButton(
                    text: StringConstants.loginWithGoogle,
                    onPressed: controller.isLoading.value 
                        ? null 
                        : controller.handleGoogleLogin,
                    isLoading: controller.isLoading.value,
                    backgroundColor: Colors.white,
                    textColor: AppColors.textPrimary,
                    height: 56,
                    icon: SizedBox(
                      width: 24,
                      height: 24,
                      child: Image.asset(
                        AppAssets.logoGoogle,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 24,
                            height: 24,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.g_mobiledata,
                              color: AppColors.primary,
                              size: 20,
                            ),
                          );
                        },
                      ),
                    ),
                    borderRadius: BorderRadius.circular(28),
                  )),
                  
                  const SizedBox(height: AppConstants.defaultPadding),
                  
                  Text(
                    'Use your BPK PENABUR email address\n(@bpkpenaburjakarta.or.id)',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}