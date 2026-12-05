import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:penabella_mobprog/constants.dart';
import 'package:penabella_mobprog/screens/detail_screen.dart';
import 'package:penabella_mobprog/widgets/custom_text.dart';

class PostCard extends StatefulWidget {
  static const String currentUserImage = "assets/images/marvel_pfp.jpg";

  final String userName;
  final String postContent;
  final String date;

  final int? numOfLikes;
  final bool? hasImage;
  final String? userImage;
  final String? postImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.hasImage,
    this.userImage,
    this.postImage,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLiked = false;
  int likeCount = 0;
  final FocusNode _commentFocusNode = FocusNode();
  final TextEditingController _commentController = TextEditingController();

  bool _isNetworkUrl(String path) {
    final uri = Uri.tryParse(path);
    return uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
  }

  Widget _buildAvatar(String? imagePath, {required double radius}) {
    final double diameter = radius * 2;
    const Widget fallbackIcon = Icon(Icons.person, color: Colors.white);

    if (imagePath == null || imagePath.trim().isEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: Colors.grey[300],
        child: fallbackIcon,
      );
    }

    final String path = imagePath.trim();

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

  Widget _buildMediaPlaceholder({String label = 'Placeholder'}) {
    return Container(
      width: double.infinity,
      height: ScreenUtil().setHeight(320),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.broken_image_outlined,
              color: Colors.grey,
              size: ScreenUtil().setSp(24),
            ),
            SizedBox(height: ScreenUtil().setHeight(4)),
            CustomText(
              text: label,
              fontSize: ScreenUtil().setSp(11),
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }

  Widget _resolveImageWidget(String path, {BoxFit fit = BoxFit.cover}) {
    if (_isNetworkUrl(path)) {
      return Image.network(
        path,
        fit: fit,
        errorBuilder: (_, __, ___) =>
            _buildMediaPlaceholder(label: 'Image unavailable'),
      );
    }
    return Image.asset(
      path,
      fit: fit,
      errorBuilder: (_, __, ___) =>
          _buildMediaPlaceholder(label: 'Image unavailable'),
    );
  }

  @override
  void initState() {
    super.initState();
    likeCount = widget.numOfLikes ?? 0;
  }

  @override
  void dispose() {
    _commentFocusNode.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _focusCommentField() {
    _commentFocusNode.requestFocus();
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

  void _openPostDetail() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: widget.userName,
          userImage: widget.userImage ?? '',
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: likeCount,
          hasImage: widget.hasImage ?? false,
          postImage: widget.postImage ?? '',
        ),
      ),
    );
  }

  Widget _buildPostMedia() {
    if (widget.hasImage != true) {
      return const SizedBox.shrink();
    }

    final double mediaWidth = double.infinity;
    final double mediaHeight = ScreenUtil().setHeight(320);

    if (widget.postImage != null && widget.postImage!.trim().isNotEmpty) {
      return Padding(
        padding: EdgeInsets.only(bottom: ScreenUtil().setHeight(5)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
          child: SizedBox(
            width: mediaWidth,
            height: mediaHeight,
            child: _resolveImageWidget(
              widget.postImage!.trim(),
              fit: BoxFit.cover,
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(bottom: ScreenUtil().setHeight(5)),
      child: _buildMediaPlaceholder(label: 'Placeholder'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return Card(
      margin: EdgeInsets.all(screenUtilSp),
      child: InkWell(
        onTap: _openPostDetail,
        child: Padding(
          padding: EdgeInsets.all(screenUtilSp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildAvatar(
                    widget.userImage,
                    radius: ScreenUtil().setSp(18),
                  ),
                  SizedBox(width: screenUtilWidth),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: screenUtilFontUserNameSize,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: screenUtilIconSize,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              _buildPostMedia(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                      color: isLiked ? shopeePrimary : Colors.grey,
                    ),
                    label: CustomText(
                      text: likeCount.toString(),
                      fontSize: ScreenUtil().setSp(12),
                      color: isLiked ? shopeePrimary : sideColor,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _focusCommentField,
                    icon: Icon(
                      Icons.comment_outlined,
                      color: Colors.grey,
                      size: ScreenUtil().setSp(15),
                    ),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.redo, color: Colors.grey),
                    label: CustomText(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  _buildAvatar(
                    PostCard.currentUserImage,
                    radius: ScreenUtil().setSp(14),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: ScreenUtil().setWidth(10)),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(25),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.all(
                          Radius.circular(ScreenUtil().setSp(10)),
                        ),
                      ),
                      child: CustomText(
                        text: 'Write a comment ... ',
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View all comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}