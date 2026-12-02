import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:penabella_mobprog/constants.dart';
import 'package:penabella_mobprog/widgets/about_card.dart';
import 'package:penabella_mobprog/widgets/custom_button.dart';
import 'package:penabella_mobprog/widgets/custom_info.dart';
import 'package:penabella_mobprog/widgets/custom_text.dart';
import 'package:penabella_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://cdn.pfps.gg/banners/3526-mf-doom.png',
                        ), // NetworkImage
                        fit: BoxFit.cover,
                      ), // DecorationImage
                    ), // BoxDecoration
                  ), // Container
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundImage: AssetImage(
                            'assets/images/marvel_pfp.jpg',
                          ), // NetworkImage
                        ), // CircleAvatar
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ), // Icon
                          ), // CircleAvatar
                        ), // Positioned
                      ],
                    ), // Stack
                  ), // Positioned
                ],
              ), // Stack
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ), // EdgeInsets.symmetric
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Luis Penabella',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ), // CustomText
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: '18',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ), // CustomText
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ), // CustomText
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ), // Icon
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '56',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ), // CustomText
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ), // CustomText
                      ],
                    ), // Row
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: "Follow",
                          onPressed: () {
                            // Handle follow button press
                          },
                        ), // CustomButton
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: "Message",
                          onPressed: () {
                            // Handle message button press
                          },
                          buttonType: 'outlined',
                        ), // CustomButton
                      ],
                    ), // Row
                  ],
                ), // Column
              ), // Padding
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: shopeePrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ), // CustomText
                  ), // Tab
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ), // CustomText
                  ), // Tab
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ), // CustomText
                  ), // Tab
                ],
              ), // TabBar
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ), // SizedBox
            ],
          ), // Column
        ), // SingleChildScrollView
      ), // Container
    ); // DefaultTabController
  }

  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: 'Luis Penabella',
          postContent: 'Few more days before christmas!',
          date: 'Today at 10:30 AM',
          numOfLikes: 24,
          userImage: 'assets/images/marvel_pfp.jpg',
        ), // PostCard
        PostCard(
          userName: 'Luis Penabella',
          postContent: "Did Kahoot today! We lost :')",
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 29,
          hasImage: true,
          postImage: 'assets/images/my_post.jpg',
          userImage: 'assets/images/marvel_pfp.jpg',
        ), // PostCard
        PostCard(
          userName: 'Luis Penabella',
          postContent: 'Class suspended?',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 867,
          userImage: 'assets/images/marvel_pfp.jpg',
        ), // PostCard
      ],
    ); // Column
  }

  Widget _about() {
    return Column(
      children: [
        AboutCard(
          title: 'Home',
          subtitle: 'Manila, Philippines',
          description: 'Metro Manila, Sampaloc City',
          userImage: 'assets/icons/home_icon.png',
        ), // CustomInfo
        AboutCard(
          title: 'Education',
          subtitle: 'National University - Manila',
          description: 'Bachelor of Information Technology',
          userImage: 'assets/icons/edu_icon.png',
        ), // CustomInfo
        AboutCard(
          title: 'Interest',
          subtitle: 'Movies and Outdoor Activities',
          description: 'Comedy, Action, Fiction | Cycling, Running',
          userImage: 'assets/icons/int_icon.png',
        ), // CustomInfo
      ],
    ); // Column
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(2),
          color: shopeePrimary,
          child: Image.network(
            'https://images.pexels.com/photos/32371909/pexels-photo-32371909.jpeg',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(2),
          color: shopeePrimary,
          child: Image.network(
            'https://images.pexels.com/photos/40771131/pexels-photo-40771131.jpeg',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(2),
          color: shopeePrimary,
          child: Image.network(
            'https://images.pexels.com/photos/6271612/pexels-photo-6271612.jpeg',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(2),
          color: shopeePrimary,
          child: Image.network(
            'https://images.pexels.com/photos/7858742/pexels-photo-7858742.jpeg',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}