


import '../../../consts/consts.dart';
import '../../controller/auth_controller.dart';
import '../../controller/biz_controller.dart';
import '../../controller/profile_controller.dart';
import '../home/terms_and_condition_pdf.dart';
import '../widgets.dart';

class ActivateUser extends StatelessWidget {
  const ActivateUser({super.key});

  @override
  Widget build(BuildContext context) {

    var authController = Get.put(AuthController());
    var controller = Get.put(BizController());
    var profileController = Get.put(ProfileController());
    return Container(
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(imgBackground), fit: BoxFit.fill)),
      child: Scaffold(
        appBar:appBarBack(context, 'Activate'),
        body:  SingleChildScrollView(
          child: Obx(()=> Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              30.heightBox,
              "Activate User".text.color(primaryColor).size(20).bold.make(),


              20.heightBox,

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: authController.activateUserIdController.value,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Enter Activator ID',
                        labelText: 'Activate ID',

                      ),
                    ),
                  ),
                  5.widthBox,
                  controller.isLoading.value?loadingIndicator(): ElevatedButton(
                    onPressed: () async{
                      await authController.userIdToName(context,authController.activateUserIdController.value.text);
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8), // Set the border radius
                      ),
                    ),
                    child: const Text('Check',style: TextStyle(color: whiteColor),),
                  )
                ],
              ),

              5.heightBox,
              "${authController.userName}".text.color(Vx.black).size(10).make(),

              20.heightBox,
              TextField(
                controller: profileController.purchaseWalletController.value,
                readOnly: true,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintText: 'Purchase Wallet',
                  labelText: 'Purchase Wallet',
                  labelStyle:const TextStyle(color:Vx.black),

                ),
              ),
              20.heightBox,
              Row(
                children: [
                  Checkbox(
                    value: authController.agreeTerms.value,
                    onChanged: (bool? value) {
                      authController.agreeTerms.value = value ?? false;
                    },
                  ),
                  Expanded(child: GestureDetector(onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>TermsAndConditionPdf()));
                  },child: "I agree terms and condition".text.make(),))
                ],
              ),

              25.heightBox,
              controller.isLoading.value?loadingIndicator() :  ourButton(
                  color: primaryColor,
                  onPress: () async {
                   await controller. activateUser(context,authController
                        .activateUserIdController.value.text.toString());
                  },
                  textColor: whiteColor,
                  title: 'Activate').box.width(context.screenWidth - 50).make(),
            ],
          )
              .box
              .white
              .shadowSm
              .rounded
              .padding(const EdgeInsets.all(16))
              .margin( const EdgeInsets.only(top: 50, left: 12, right: 12))
              .make(),
          ),
        ),
      ),

    );
  }
}