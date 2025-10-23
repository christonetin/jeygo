import '../../views/profile/update_profile.dart';


import '../../controller/auth_controller.dart';
import '../../views/profile/profile_index.dart';
import '../../controller/profile_controller.dart';
import '../../consts/consts.dart';

import '../auth_screen/password_change.dart';
import '../home/about_us.dart';

import '../widgets.dart';

class ProfileScreen extends StatelessWidget {
 const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
      var controller = Get.put(ProfileController());
  var authController = Get.put(AuthController());

  controller.getUserData();

    return  Scaffold(
      resizeToAvoidBottomInset: false,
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
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(imgBackground), fit: BoxFit.fill)),
            child: SafeArea(
              child: Column(

                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: const Icon(
                        Icons.edit,
                        color: secondColor,
                      ).onTap(() {
                     Navigator.push(context, MaterialPageRoute(builder: (context)=>const UpdateProfile()));
                      }),
                    ),
                  ),
                  Padding(
                    padding:const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(children: [
                 SizedBox(
                      width: 100,
                      child: controller.profile.value.toString() != '' ? Image.network(
                                    '$imgUrl/profile_photo/${controller.profile.value.toString()}',
                                    width: 100,
                                    fit: BoxFit.cover,
                                  ).box.roundedFull.clip(Clip.antiAlias).make() :   Image.asset(
                                  imgProfile2,
                                  width: 100,
                                  fit: BoxFit.cover,
                                ).box.roundedFull.clip(Clip.antiAlias).make(),
                    ),
                     13.widthBox,
                      if (controller.data != null)
                        Expanded(
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            controller.name.value
                                .text
                                .fontFamily(semiBold)
                                .color(secondColor)
                                .make(),
                            const SizedBox(
                              height: 2,
                            ),
                            Text(
                              controller.mobile.value,
                              style: TextStyle(color: secondColor),
                            ),
                          ],
                        )),
                      OutlinedButton(
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                            color: secondColor,
                          )),
                          onPressed: () {
                            authController.logout(context);
                          },
                          child: Text(
                            'Logout',
                            style: TextStyle(color: secondColor, fontFamily: semiBold),
                          )),
                    ]),
                  ),
                 45.heightBox,

                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [


                         ListTile(

                                leading: Image.asset(
                                  imgProfile2,
                                  width: 22,
                                ),
                                title: "Profile".text.semiBold.color(primaryColor).make(),
                              )
                        .box
                        .white
                        .rounded
                        .shadowSm
                         .margin(EdgeInsets.all(12))
                        .padding(EdgeInsets.symmetric(horizontal: 16))

                        .make()
                        .box
                        .make().onTap((){
                           Navigator.push(context, MaterialPageRoute(builder: (context)=>const UpdateProfile()));
                        }),
                        ListTile(

                          leading: Image.asset(
                            changePassword,
                            width: 22,
                          ),
                          title: "Password Change".text.semiBold.color(primaryColor).make(),
                        )
                            .box
                            .white
                            .rounded
                            .shadowSm
                            .margin(EdgeInsets.all(12))
                            .padding(EdgeInsets.symmetric(horizontal: 16))

                            .make()
                            .box
                            .make().onTap((){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>const PasswordChange()));
                        }),

                         ListTile(

                                leading: Image.asset(
                                  logout,
                                  width: 22,
                                ),
                                 title: "Logout".text.semiBold.color(primaryColor).make(),
                              )
                        .box
                        .white
                        .rounded
                        .shadowSm
                        .margin(const EdgeInsets.all(12))
                        .padding(const EdgeInsets.symmetric(horizontal: 16))
                        .make()
                        .box
                        .make().onTap((){
                          authController.logout(context);
                        }),
                      ],
                    ),
                  ),


                ],
              ),
            ),
          ),
         
        );
   
   
  }
}
