import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String date;
  final String? imageUrl;
  final Widget? icon;
  final IconData fallbackIcon;
  final bool unread;
  final bool showMoreIcon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.date = '',
    this.imageUrl,
    this.icon,
    this.fallbackIcon = Icons.person_rounded,
    this.unread = false,
    this.showMoreIcon = false,
  });

  bool _isNetworkPath(String path) {
    final trimmed = path.trim();
    return trimmed.startsWith('http://') || trimmed.startsWith('https://');
  }

  Widget _buildLeading() {
    final path = (imageUrl ?? '').trim();

    if (path.isNotEmpty) {
      if (_isNetworkPath(path)) {
        return ClipOval(
          child: Image.network(
            path,
            width: 44.r,
            height: 44.r,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _buildFallbackAvatar(),
          ),
        );
      }
      return ClipOval(
        child: Image.asset(
          path,
          width: 44.r,
          height: 44.r,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _buildFallbackAvatar(),
        ),
      );
    }

    if (icon != null) {
      return CircleAvatar(
        radius: 22.r,
        backgroundColor: APP_PRIMARY.withOpacity(.12),
        child: icon,
      );
    }

    return _buildFallbackAvatar();
  }

  Widget _buildFallbackAvatar() {
    return CircleAvatar(
      radius: 22.r,
      backgroundColor: APP_PRIMARY.withOpacity(.12),
      child: Icon(fallbackIcon, color: APP_PRIMARY, size: 22.r),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: unread ? const Color(0xFFF8F6FC) : Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 17.w, vertical: 15.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLeading(),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(color: APP_TEXT, fontSize: 12.sp, height: 1.35),
                    children: [
                      TextSpan(
                        text: name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: ' $post'),
                    ],
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  description,
                  style: TextStyle(color: APP_MUTED, fontSize: 10.sp),
                ),
                if (date.trim().isNotEmpty) ...[
                  SizedBox(height: 6.h),
                  Text(
                    date,
                    style: TextStyle(
                      color: APP_PRIMARY,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (unread)
            Container(
              width: 7.r,
              height: 7.r,
              margin: EdgeInsets.only(top: 6.h),
              decoration: const BoxDecoration(
                color: APP_PRIMARY,
                shape: BoxShape.circle,
              ),
            ),
          if (showMoreIcon) Icon(Icons.more_horiz, color: APP_MUTED, size: 20.r),
        ],
      ),
    );
  }
}
