
import '../../controller/app_controller.dart';


import '../../consts/consts.dart';

import '../widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {

    var appController = Get.put(AppController());
    appController.getBanners();
    return  Scaffold(
      drawer: drawerCardMember(context),
       appBar:  AppBar(
         iconTheme:const IconThemeData(color: Vx.white),
          backgroundColor: primaryColor,
          centerTitle: true,

          actions: [
            notificationBell(context),
          ],
          title: const Text(
            appName,
            style: TextStyle(color:secondColor),
          ),
        
        ),
      body: Container(

        color: whiteColor,
        child: SafeArea(

           child: Column(
        children: [
          Expanded(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(children: [
            20.heightBox,
            Image.asset("assets/banner1.jpg"),
            10.heightBox,
            Image.asset("assets/banner2.jpg"),
          ],),
        ),
          ),

        ],
           ),
        ),
      ),
    );
  }
}
