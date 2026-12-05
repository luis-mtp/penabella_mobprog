import 'package:flutter/material.dart';
import 'package:penabella_mobprog/widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        CustomInfo(
          userName: 'Steve Rogers',
          userImage: 'assets/images/captain_america_pfp.jpg',
          postContent: 'I can do this all day! #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 10,
          description: 'Steve Rogers uploaded a post.',
        ),
        CustomInfo(
          userName: 'Tony Stark',
          userImage: 'assets/images/iron_man_pfp.jpg',
          postContent: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist', 
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          postImage: 'assets/images/iron_man.jpg',
          description: 'Tony Stark uploaded a photo.',
        ),
        CustomInfo(
          userName: 'yaBoiClint',
          userImage: 'assets/images/hawkeye_pfp.jpg',
          postContent: "Retiring from this hero stuff. See ya'll in japan. #GettingOld", 
          date: 'April 26, 2019',
          numOfLikes: 2,
          description: 'yaBoiClint uploaded a post.',
        ),
        CustomInfo(
          userName: 'THE Hulk',
          userImage: 'assets/images/hulk_pfp.jpg',
          postContent: 'This banner, not hulk! #HulkSmash', 
          date: '5 days ago',
          numOfLikes: 66,
          hasImage: true,
          postImage: 'assets/images/hulk_post.jpg',
          description: 'THE Hulk uploaded a photo.',
        ),
        CustomInfo(
          userName: 'Placeholder 5',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          hasImage: true,
          description: 'Placeholder uploaded a photo.',
        ),
        CustomInfo(
          userName: 'Placeholder 6',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          description: 'Placeholder uploaded a post.',
        ),
        CustomInfo(
          userName: 'Bruce Wayne',
          userImage: 'assets/images/batman_pfp.jpg',
          postContent: "I am not batman. #ImBatman", 
          date: '1 day ago',
          numOfLikes: 18,
          description: 'Bruce Wayne uploaded a post.',
        ),
        CustomInfo(
          userName: 'Placeholder 8',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          hasImage: true,
          description: 'Placeholder uploaded a photo.',
        ),
        CustomInfo(
          userName: 'Placeholder 9',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          hasImage: true,
          description: 'Placeholder uploaded a photo.',
        ),
        CustomInfo(
          userName: 'Placeholder 10',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          description: 'Placeholder uploaded a post.',
        ),
        CustomInfo(
          userName: 'Placeholder 11',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          description: 'Placeholder uploaded a post.',
        ),
        CustomInfo(
          userName: 'Placeholder 12',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          description: 'Placeholder uploaded a post.',
        ),
        CustomInfo(
          userName: 'Placeholder 13',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          description: 'Placeholder uploaded a post.',
        ),
        CustomInfo(
          userName: 'Placeholder 14',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          description: 'Placeholder uploaded a post.',
        ),
        CustomInfo(
          userName: 'Placeholder 15',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          description: 'Placeholder uploaded a post.',
        ),
        CustomInfo(
          userName: 'Placeholder 16',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          description: 'Placeholder uploaded a post.',
        ),
        CustomInfo(
          userName: 'Placeholder 17',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          description: 'Placeholder uploaded a post.',
        ),
        CustomInfo(
          userName: 'Placeholder 18',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          description: 'Placeholder uploaded a post.',
        ),
        CustomInfo(
          userName: 'Placeholder 19',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          description: 'Placeholder uploaded a post.',
        ),
        CustomInfo(
          userName: 'Placeholder 20',
          postContent: "Placeholder", 
          date: 'X days ago',
          numOfLikes: 1,
          description: 'Placeholder uploaded a post.',
        ),
      ],
    );
  }
}