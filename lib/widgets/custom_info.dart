import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:penabella_mobprog/constants.dart';
import 'package:penabella_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatefulWidget {
  final String userName;
  final String post;
  final String description;

  final bool? hasImage;
  final String? userImage;

  const CustomInfo({
    super.key,
    required this.userName,
    required this.post,
    required this.description,
    this.hasImage,
    this.userImage,
  });

  @override
  State<CustomInfo> createState() => _CustomInfoState();
}

class _CustomInfoState extends State<CustomInfo> {
  bool _isNetworkUrl(String path) {
    final uri = Uri.tryParse(path);
    return uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
  }

  Widget _buildAvatar() {
    final double radius = ScreenUtil().setSp(18);
    final double diameter = radius * 2;
    const Widget fallbackIcon = Icon(Icons.person, color: Colors.white);

    if (widget.userImage == null || widget.userImage!.trim().isEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: Colors.grey[300],
        child: fallbackIcon,
      );
    }

    final String path = widget.userImage!.trim();

    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[300],
      child: ClipOval(
        child: SizedBox(
          width: diameter,
          height: diameter,
          child: _isNetworkUrl(path)
              ? Image.network(
                  path,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Center(child: fallbackIcon),
                )
              : Image.asset(
                  path,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Center(child: fallbackIcon),
                ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);

    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: screenUtilWidth,
        vertical: ScreenUtil().setHeight(3),
      ),
      child: Padding(
        padding: EdgeInsets.all(screenUtilSp),
        child: Row(
          children: [
            _buildAvatar(),
            SizedBox(width: screenUtilWidth),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: widget.userName,
                    fontSize: screenUtilFontUserNameSize,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomText(
                    text: 'Post: ${widget.post}',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: widget.description,
                    fontSize: ScreenUtil().setSp(12),
                    color: sideColor,
                    fontStyle: FontStyle.italic,
                  ),
                ],
              ),
            ),
            SizedBox(width: screenUtilWidth),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}