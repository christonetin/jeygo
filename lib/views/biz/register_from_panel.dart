

import '../../controller/profile_controller.dart';

import '../../controller/biz_controller.dart';

import '../../../consts/consts.dart';
import '../../controller/auth_controller.dart';
import '../home/terms_and_condition_pdf.dart';
import '../widgets.dart';

class RegisterFromPanel extends StatelessWidget {
  const RegisterFromPanel({super.key});

  @override
  Widget build(BuildContext context) {
    var authController = Get.put(AuthController());
    var controller = Get.put(BizController());
    var profileController = Get.put(ProfileController());
    controller. onInit();
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: appBarBack(context, "New Register"),
      body:  SingleChildScrollView(
        child: Obx(()=> Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            30.heightBox,
            "Register User".text.color(primaryColor).size(20).italic.bold.make(),
            20.heightBox,
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: authController.sponsorIdController.value,
                    decoration:  InputDecoration(
                      border:const OutlineInputBorder(),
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
                    await authController.checkSponsorId(context);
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
            "${authController.sponsorName}".text.color(Vx.black).size(10).make(),
            5.heightBox,

            TextField(
              controller: controller.nameController.value,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: 'Enter Name',
                labelText: 'Name',
                labelStyle:const TextStyle(color:Vx.black),
                errorText: controller.nameValidate.value
                    ? 'Value can\'t Be Empty'
                    : null,

              ),
            ),
            20.heightBox,
            TextField(
              controller: controller.mobileController.value,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: 'Enter Mobile Number',
                labelText: 'Mobile',
                labelStyle:const TextStyle(color:Vx.black),
                errorText: controller.mobileValidate.value
                    ? 'Value can\'t Be Empty'
                    : null,
              ),
            ),
            20.heightBox,
            TextField(
              controller: controller.mailController.value,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: 'Email id',
                labelText: 'Mail id',
                labelStyle:const TextStyle(color:Vx.black),
                errorText: controller.mailValidate.value
                    ? 'Value can\'t Be Empty'
                    : null,
              ),
            ),
            20.heightBox,
            TextField(
              controller: controller.passwordController.value,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: 'Enter Password',
                labelText: 'Password',
                labelStyle:const TextStyle(color:Vx.black),
                errorText: controller.passwordValidate.value
                    ? 'Value can\'t Be Empty'
                    : null,
              ),
            ),
            20.heightBox,
            DropdownButtonFormField<int>(
              value: controller.selectedPlan.value,
              decoration: InputDecoration(
                labelText: "Select Plan",
                border: OutlineInputBorder(),
              ),
              items: controller.planAmounts
                  .map((amount) => DropdownMenuItem<int>(
                value: amount,
                child: Text("₹ $amount"),
              ))
                  .toList(),
              onChanged: (value) {
                controller.selectedPlan.value = value!;
              },
            ),
            20.heightBox,
            DropdownButtonFormField<String>(
              value: controller.position.value,
              decoration: InputDecoration(
                labelText: "Position",
                border: OutlineInputBorder(),
              ),
              items: ["LEFT", "RIGHT"].map((pos) {
                return DropdownMenuItem(
                  value: pos,
                  child: Text(pos),
                );
              }).toList(),
              onChanged: (value) {

                controller.position.value=value!;
              },
            ),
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

            controller.isLoading.value?loadingIndicator() :  ourButton(
                color: primaryColor,
                onPress: () async {
                  controller.isLoading.value=true;

                  controller.isLoading.value=false;
                },
                textColor: whiteColor,
                title: 'Register').box.width(context.screenWidth - 50).make(),
          ],
        )
            .box
            .white
            .shadowSm
            .rounded
            .padding(EdgeInsets.all(16))
            .margin(EdgeInsets.only(top: 50, left: 12, right: 12))
            .make(),
        ),
      ),
    );
  }
}