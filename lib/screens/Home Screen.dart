import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:assiment_facebook/Thame/app_colors.dart';
import 'package:assiment_facebook/widgets/constants.dart';
import 'package:assiment_facebook/widgets/shared_widgets.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<String> _stories = [
    AppImages.storyCreate,
    AppImages.story1,
    AppImages.story2,
  ];

  Widget _topBarIcon(String assetPath) {
    return SvgPicture.asset(
      assetPath,
      width: 26,
      height: 26,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    const Text(
                      'Facebook',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    _topBarIcon(AppImages.icAdd),
                    const SizedBox(width: 14),
                    _topBarIcon(AppImages.icSearch),
                    const SizedBox(width: 14),
                    _topBarIcon(AppImages.icMessenger),
                  ],
                ),
              ),
              Container(
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AppColors.divider),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom:
                          BorderSide(color: AppColors.primary, width: 3),
                        ),
                      ),
                      child: const Icon(
                        Icons.home,
                        color: AppColors.primary,
                        size: 28,
                      ),
                    ),
                    const Icon(Icons.ondemand_video, size: 26),
                    const Icon(Icons.storefront_outlined, size: 26),
                    const Icon(Icons.account_circle_outlined, size: 26),
                    const Icon(Icons.notifications_none, size: 28),
                    const ProfileAvatar(radius: 14),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  children: [
                    ProfileAvatar(radius: 20),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "What's in Your Mind?",
                        style:
                        TextStyle(color: AppColors.textGrey, fontSize: 16),
                      ),
                    ),
                    Icon(Icons.photo_library, color: AppColors.green),
                  ],
                ),
              ),
              Container(height: 6, color: AppColors.divider),
              SizedBox(
                height: 175,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.all(8),
                  children: [
                    for (final story in _stories)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: AppImage(
                            path: story,
                            width: 105,
                            height: 175,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Container(height: 6, color: AppColors.divider),
              const Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  children: [
                    AssetAvatar(path: AppImages.routeLogo, radius: 22),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Route',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              '8h . ',
                              style: TextStyle(
                                color: AppColors.textGrey,
                                fontSize: 12,
                              ),
                            ),
                            Icon(
                              Icons.public,
                              size: 12,
                              color: AppColors.textGrey,
                            ),
                          ],
                        ),
                      ],
                    ),
                    Spacer(),
                    Icon(Icons.more_horiz),
                  ],
                ),
              ),
              const AppImage(
                path: AppImages.routePost,
                width: double.infinity,
                height: 270,
              ),
              const Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(Icons.favorite_border, size: 26),
                    SizedBox(width: 14),
                    Icon(Icons.chat_bubble_outline, size: 24),
                    SizedBox(width: 14),
                    Icon(Icons.send_outlined, size: 24),
                    Spacer(),
                    Icon(Icons.bookmark_border, size: 26),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileAvatar extends StatelessWidget {
  final double radius;

  const ProfileAvatar({super.key, required this.radius});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox(
        width: radius * 2,
        height: radius * 2,
        child: Image.asset(
          AppImages.profileMessi,
          fit: BoxFit.cover,
          alignment: Alignment.center,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: AppColors.placeholder,
              alignment: Alignment.center,
              child: const Icon(Icons.person, color: AppColors.textGrey),
            );
          },
        ),
      ),
    );
  }
}