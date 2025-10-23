import '../../consts/consts.dart';
import '../../controller/auth_controller.dart';
import '../widgets.dart';
import 'login_screen.dart';

class RegisterOpen extends StatelessWidget {
  const RegisterOpen({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(AuthController());
    return Container(
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(imgBackground), fit: BoxFit.fill)),
      child: Scaffold(
        body:   Obx(()=> Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                (context.screenHeight * 0.10).heightBox,
                Image.asset(icAppLogo)
                    .box
                    .black
                    .size(77, 77)
                    .padding(const EdgeInsets.all(8))
                    .rounded
                    .make(),
                "Register $appName".text.fontFamily(bold).white.size(18).make(),
                50.heightBox,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    20.heightBox,
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: controller.sponsorIdController.value,
                            decoration:  InputDecoration(
                              border: const OutlineInputBorder(),
                              hintText: 'Enter Sponsor ID',
                              labelText: 'Sponsor ID',
                              errorText: controller.sponsorIdValidate.value
                                  ? 'Value can\'t Be Empty'
                                  : null,
                            ),
                          ),
                        ),
                        5.widthBox,
                        controller.isLoading.value?loadingIndicator(): ElevatedButton(
                          onPressed: () async{
                            await controller.checkSponsorId(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8), // Set the border radius
                            ),
                          ),
                          child:const Text('Check',style: TextStyle(color: whiteColor),),
                        )
                      ],
                    ),


                    5.heightBox,
                    "${controller.sponsorName}".text.color(Vx.black).size(10).make(),
                    5.heightBox,
                    TextField(
                      controller: controller.nameController.value,

                      decoration:  InputDecoration(
                        border:const  OutlineInputBorder(),
                        hintText: 'Enter Your Name',
                        labelText: 'Name',
                        errorText: controller.nameValidate.value
                            ? 'Value can\'t Be Empty'
                            : null,
                      ),),
                    20.heightBox,
                    TextField(
                      controller: controller.mobileController.value,

                      decoration:  InputDecoration(
                        border:const  OutlineInputBorder(),
                        hintText: 'Enter Your Mobile',
                        labelText: 'Mobile',
                        errorText: controller.mobileValidate.value
                            ? 'Value can\'t Be Empty'
                            : null,
                      ),),
                    20.heightBox,
                    TextField(
                      controller: controller.emailController.value,

                      decoration:  InputDecoration(
                        border:const  OutlineInputBorder(),
                        hintText: 'Enter Mail id',
                        labelText: 'E-Mail',
                        errorText: controller.mailValidate.value
                            ? 'Value can\'t Be Empty'
                            : null,
                      ),),
                    20.heightBox,
                    TextField(
                      controller: controller.passwordController.value,

                      decoration:  InputDecoration(
                        border: const OutlineInputBorder(),
                        hintText: 'Enter Your New Password',
                        labelText: 'Password',
                        errorText: controller.passwordValidate.value
                            ? 'Value can\'t Be Empty'
                            : null,
                      ),),
                    20.heightBox,
                    controller.isLoading.value?loadingIndicator() :  ourButton(
                        title: 'Register',
                        color: primaryColor,
                        textColor: whiteColor,
                        onPress: () async {
                          await controller.registerUser(context);
                        }).box.width(context.screenWidth - 50).make(),

                    20.heightBox,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        "If Already Register Please ".text.make(),
                        " Click Here Login".text.color(primaryColor).bold.make().onTap((){
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) =>const  LoginScreen()));
                        }),
                      ],)




                  ],
                )
                    .box
                    .white
                    .rounded
                    .padding(const EdgeInsets.all(16))
                    .width(context.screenWidth - 70)
                    .shadowSm
                    .make(),

              ],
            ),
          ),
        ),
        ),
      ),

    );
  }
}
