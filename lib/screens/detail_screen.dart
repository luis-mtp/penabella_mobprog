import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:penabella_mobprog/constants.dart';
import 'package:penabella_mobprog/widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.postImage = '',
    this.userImage = '',
  });

  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final bool? hasImage;
  final String userImage;
  final String postImage;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late bool isLiked;
  late int likeCount;

  @override
  void initState() {
    super.initState();
    isLiked = false;
    likeCount = widget.numOfLikes ?? 0;
  }

  void _toggleLike() {
    setState(() {
      if (isLiked) {
        isLiked = false;
        likeCount--;
      } else {
        isLiked = true;
        likeCount++;
      }
    });
  }

  bool _isNetworkUrl(String path) {
    final uri = Uri.tryParse(path);
    return uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
  }

  Widget _buildAvatar() {
    final double radius = ScreenUtil().setWidth(20);
    final double diameter = radius * 2;
    const Widget fallbackIcon = Icon(Icons.person, color: Colors.white);

    if (widget.userImage.trim().isEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: Colors.grey[300],
        child: fallbackIcon,
      );
    }

    final String path = widget.userImage.trim();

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

  Widget _buildPostMedia() {
    if (widget.hasImage != true && widget.postImage.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    final String path = widget.postImage.trim();

    if (path.isEmpty) {
      return Container(
        width: double.infinity,
        height: ScreenUtil().setHeight(250),
        color: Colors.grey[200],
        child: const Center(
          child: Icon(Icons.image_not_supported, color: Colors.grey, size: 40),
        ),
      );
    }

    return _isNetworkUrl(path)
        ? Image.network(
            path,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: double.infinity,
              height: ScreenUtil().setHeight(250),
              color: Colors.grey[200],
              child: const Center(
                child: Icon(Icons.broken_image, color: Colors.grey, size: 40),
              ),
            ),
          )
        : Image.asset(
            path,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: double.infinity,
              height: ScreenUtil().setHeight(250),
              color: Colors.grey[200],
              child: const Center(
                child: Icon(Icons.broken_image, color: Colors.grey, size: 40),
              ),
            ),
          );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar( 
        backgroundColor: shopeePrimary,
        shadowColor: textColorWhite,
        elevation: 2,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.arrow_back,
            color: textColorWhite,
            size: ScreenUtil().setSp(20),
            weight: 700,
          ),
        ),
        title: CustomText(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: textColorWhite,
          fontFamily: 'Klavika',
          fontWeight: FontWeight(700),
          )
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPostMedia(),
            SizedBox(height: ScreenUtil().setHeight(20)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: Row(
                children: [
                  _buildAvatar(),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(13),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(4)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(15),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz, color: Colors.grey),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(15)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(14),
                color: Colors.black,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(15)),
            const Divider(),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                      color: isLiked ? shopeePrimary : subtitleColor,
                      size: ScreenUtil().setSp(20),
                    ),
                    label: CustomText(
                      text: (likeCount == 0) ? 'Like' : likeCount.toString(),
                      fontSize: ScreenUtil().setSp(12),
                      color: isLiked ? shopeePrimary : subtitleColor,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.comment,
                      color: subtitleColor,
                      size: ScreenUtil().setSp(15),
                    ),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: subtitleColor,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.share,
                      color: subtitleColor,
                      size: ScreenUtil().setSp(15),
                    ),
                    label: CustomText(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: subtitleColor,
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