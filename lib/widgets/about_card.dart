import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:penabella_mobprog/constants.dart';
import 'package:penabella_mobprog/widgets/custom_text.dart';

class AboutCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;
  final String? userImage;
  final IconData fallbackIcon;

  const AboutCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.description,
    this.userImage,
    this.fallbackIcon = Icons.person,
  });

  bool _isNetworkUrl(String path) {
    final uri = Uri.tryParse(path);
    return uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
  }

  Widget _buildLeadingAvatar() {
    final double radius = ScreenUtil().setSp(18);
    final double diameter = radius * 2;
    final Widget fallback = Icon(fallbackIcon, color: Colors.white);

    if (userImage == null || userImage!.trim().isEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: Colors.grey[300],
        child: fallback,
      );
    }

    final String path = userImage!.trim();

    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.white,
      child: ClipOval(
        child: SizedBox(
          width: diameter,
          height: diameter,
          child: _isNetworkUrl(path)
              ? Image.network(
                  path,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Center(child: fallback),
                )
              : Image.asset(
                  path,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Center(child: fallback),
                ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);

    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: screenUtilWidth),
      padding: EdgeInsets.all(screenUtilSp),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey[300]!,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          _buildLeadingAvatar(),
          SizedBox(width: screenUtilWidth),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: title,
                  fontSize: ScreenUtil().setSp(15),
                  color: shopeePrimary,
                  fontWeight: FontWeight.bold,
                ),
                CustomText(
                  text: subtitle,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(10),
                  color: subtitleColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}