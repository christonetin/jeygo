

import '../../controller/message_controller.dart';

import '../../controller/biz_controller.dart';

import '../../../consts/consts.dart';

import '../widgets.dart';



class CreateMessage extends StatelessWidget {
  const CreateMessage({super.key});

  @override
  Widget build(BuildContext context) {

    var controller = Get.put(MessageController());
    return Container(
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(imgBackground), fit: BoxFit.fill)),
      child: Scaffold(
        appBar: AppBar(),
        body:  SingleChildScrollView(
          child: Obx(()=> Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              30.heightBox,
              "Create Message".text.color(primaryColor).size(20).bold.make(),


              20.heightBox,


              TextField(
                controller: controller.subjectController.value,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintText: 'Subject Of Message',
                  labelText: 'Subject',
                  labelStyle:const TextStyle(color:Vx.black),
                  errorText: controller.subjectValidate.value
                      ? 'Value can\'t Be Empty'
                      : null,

                ),
              ),
              20.heightBox,
              TextField(
                controller: controller.descriptionController.value,
                maxLines: 2,
                decoration: InputDecoration(

                  border: const OutlineInputBorder(),
                  hintText: 'Description Of Message',
                  labelText: 'Description',
                  labelStyle:const TextStyle(color:Vx.black),


                ),
              ),


              20.heightBox,
              controller.isLoading.value?loadingIndicator() :  ourButton(
                  color: primaryColor,
                  onPress: () async {
                    controller.isLoading.value=true;
                    await controller. createMessage(context);
                    controller.isLoading.value=false;
                  },
                  textColor: whiteColor,
                  title: 'Send').box.width(context.screenWidth - 50).make(),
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
      ),

    );
  }
}