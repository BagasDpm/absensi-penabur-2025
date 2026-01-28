part of '../../auth.dart';

class LoginCarouselWidget extends StatefulWidget {
  const LoginCarouselWidget({super.key});

  @override
  State<LoginCarouselWidget> createState() => _LoginCarouselWidgetState();
}

class _LoginCarouselWidgetState extends State<LoginCarouselWidget> {
  int _currentIndex = 0;
  final CarouselSliderController _carouselController = CarouselSliderController();

  final List<CarouselSlideData> _slides = [
    CarouselSlideData(
      title: 'Welcome to SAS',
      description: 'Your all-in-one employee management system for BPK PENABUR Jakarta.',
      icon: Icons.business,
      color: AppColors.primary,
    ),
    CarouselSlideData(
      title: 'Attendance Made Easy',
      description: 'Clock in and out with location-based verification for accurate attendance tracking.',
      icon: Icons.access_time,
      color: AppColors.success,
    ),
    CarouselSlideData(
      title: 'Leave Management',
      description: 'Submit and track your leave requests with real-time approval status.',
      icon: Icons.event_available,
      color: AppColors.warning,
    ),
    CarouselSlideData(
      title: 'Stay Connected',
      description: 'Access company news, events, and important announcements anytime.',
      icon: Icons.notifications_active,
      color: AppColors.error,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CarouselSlider.builder(
          carouselController: _carouselController,
          itemCount: _slides.length,
          itemBuilder: (context, index, realIndex) {
            final slide = _slides[index];
            return _buildCarouselSlide(slide);
          },
          options: CarouselOptions(
            height: 400,
            viewportFraction: 1.0,
            enableInfiniteScroll: true,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayAnimationDuration: AppConstants.animationDuration,
            autoPlayCurve: Curves.fastOutSlowIn,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        ),
        
        const SizedBox(height: 20),
        
        _buildIndicator(),
      ],
    );
  }

  Widget _buildCarouselSlide(CarouselSlideData slide) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: slide.color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: slide.color.withValues(alpha: 0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Container(
                decoration: BoxDecoration(
                  color: slide.color,
                  borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                ),
                child: Icon(
                  slide.icon,
                  color: Colors.white,
                  size: 64,
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 32),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              slide.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          
          const SizedBox(height: 16),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              slide.description,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
                height: 1.4,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_slides.length, (index) {
        return GestureDetector(
          onTap: () {
            _carouselController.animateToPage(index);
          },
          child: AnimatedContainer(
            duration: AppConstants.animationDuration,
            margin: const EdgeInsets.symmetric(horizontal: 6),
            width: _currentIndex == index ? 32 : 12,
            height: 12,
            decoration: BoxDecoration(
              color: _currentIndex == index 
                  ? _slides[index].color 
                  : AppColors.textDisabled,
              borderRadius: BorderRadius.circular(6),
              boxShadow: _currentIndex == index ? [
                BoxShadow(
                  color: _slides[index].color.withValues(alpha: 0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ] : null,
            ),
          ),
        );
      }),
    );
  }
}

class CarouselSlideData {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  CarouselSlideData({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}