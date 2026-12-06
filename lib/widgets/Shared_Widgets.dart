import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:assiment_facebook/Thame/app_colors.dart';
import 'package:assiment_facebook/widgets/constants.dart';

class AppImage extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;

  const AppImage({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: AppColors.placeholder,
          alignment: Alignment.center,
          child: const Icon(Icons.broken_image, color: AppColors.textGrey),
        );
      },
    );
  }
}

class AssetAvatar extends StatelessWidget {
  final String path;
  final double radius;

  const AssetAvatar({super.key, required this.path, required this.radius});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: AppImage(
        path: path,
        width: radius * 2,
        height: radius * 2,
      ),
    );
  }
}

class FacebookLogo extends StatelessWidget {
  final double size;

  const FacebookLogo({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      AppImages.fbLogo,
      width: size,
      height: size,
      fit: BoxFit.contain,
    );
  }
}

class MetaLogo extends StatelessWidget {
  const MetaLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppImage(
      path: AppImages.metaLogo,
      height: 50,
      fit: BoxFit.contain,
    );
  }
}