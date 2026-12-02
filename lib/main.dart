import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:penabella_mobprog/screens/home_screen.dart';
import 'package:penabella_mobprog/screens/newsfeed_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:penabella_mobprog/screens/notification_screen.dart';
import 'package:penabella_mobprog/screens/profile_screen.dart';
import 'package:penabella_mobprog/screens/userProfile_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Facebook Replication",
          initialRoute: "/home",
          routes: {
            "/newsfeed": (context) => const NewsFeedScreen(),
            "/home": (context) => const HomeScreen(),
            "/notificationScreen": (context) => const NotificationScreen(),
            "/profileScreen": (context) => const ProfileScreen() 
          }
        );
      },
    );
  }
}
