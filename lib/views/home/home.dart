import 'package:jeyg/controller/auth_controller.dart';
import 'package:jeyg/views/biz/team/tree.dart';

import '../../controller/app_controller.dart';
import '../biz/dash_board.dart';
import '../biz/wallet/withdraw.dart';
import '../widgets.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import '../../../consts/consts.dart';
import '../profile/profile_screen.dart';
import 'home_page.dart';

// ignore: must_be_immutable
class Home extends StatelessWidget {
   Home({super.key});
     var controller = Get.put(AppController());
     var authController = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {


  var navBody = [
    const HomePage(),
     Tree(passUserid: authController.userId.value),
    const Withdraw(),
    const ProfileScreen(),
   
  ];
    return WillPopScope(

      onWillPop: () async {
        showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) => exitDialog(context));
        return false;
      },
   child: Scaffold( 
       
         body:Column(
            children: [
              Obx(
                () => Expanded(
                  child: navBody.elementAt(controller.currentNavIndex.value),
                ),
              ),
            ],
          ),
       bottomNavigationBar: CurvedNavigationBar(
         items: [
           Icon(Icons.house, size: MediaQuery.of(context).size.width < 360 ? 20 : 24),
           Icon(Icons.add_box_outlined, size: MediaQuery.of(context).size.width < 360 ? 20 : 24),
           Icon(Icons.shopping_bag, size: MediaQuery.of(context).size.width < 360 ? 20 : 24),
           Icon(Icons.people_alt, size: MediaQuery.of(context).size.width < 360 ? 20 : 24),
         ],
         onTap: (value) {
           controller.currentNavIndex.value = value;
         },
         backgroundColor: primaryColor, // so the curve looks clean

         height: MediaQuery.of(context).size.width < 360 ? 50 : 60, // smaller height on small screens
         animationDuration: const Duration(milliseconds: 300),
         animationCurve: Curves.easeInOut,
       ),



       
        ),

       
    );
  }
}
