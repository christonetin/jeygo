

import 'package:intl/intl.dart';
import 'package:flutter/services.dart';
import 'package:jeyg/controller/team_controller.dart';

import '../consts/consts.dart';
import '../controller/auth_controller.dart';
import '../controller/message_controller.dart';
import '../controller/profile_controller.dart';

import 'biz/history/income_to_purchase_transfer_history.dart';

import 'biz/income/income_binary.dart';
import 'biz/income/income_monthly.dart';
import 'biz/income/income_referral.dart';
import 'biz/income/income_weekly.dart';
import 'biz/income/income_yearly.dart';
import 'biz/team/level_index.dart';
import 'biz/team/tree.dart';
import 'biz/wallet/income_to_purchase_transfer.dart';

import 'profile/change_password.dart';
import 'profile/update_account.dart';
import 'profile/update_profile.dart';
import 'biz/dash_board.dart';
import 'biz/history/deposit_history.dart';

import 'biz/history/withdraw_history.dart';

import 'biz/team/referral_link.dart';
import 'biz/team/referral_team.dart';
import 'biz/wallet/deposit.dart';
import 'biz/wallet/withdraw.dart';
import 'home/home.dart';
import 'message/create_message.dart';
import 'message/receive_message.dart';
import 'message/sent_messages.dart';


Widget notificationBell(context){
  var controller = Get.put(MessageController());
  controller.onInit();
  return   Stack(
    children: [
      IconButton(
        icon:const Icon(Icons.notifications,color: secondColor,),
        onPressed: () async {
          await controller. notificationClear(context);
        },
      ),
      Positioned(
        right: 0,
        child: Container(
          padding: const EdgeInsets.all(2.0),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(10),
          ),
          constraints:  BoxConstraints(
            minWidth: 16,
            minHeight: 16,
          ),
          child: Text(controller.notificationCont.value.toString(),style: TextStyle(color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,),textAlign: TextAlign.center,),),),
    ],
  );
}
Widget drawerCardMember(context) {
  var controller = Get.put(ProfileController());
  var authController = Get.put(AuthController());
  var teamController=Get.put(TeamController());
  controller.onInit();
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        UserAccountsDrawerHeader(
          accountName: Text(
            controller.nameController.value.text.toString(),
            style: const TextStyle(color:whiteColor,fontWeight: FontWeight.bold),
          ),
          accountEmail: Text(controller.userId.value.toString() ,style: const TextStyle(color:whiteColor),),
          currentAccountPicture: controller.profile.value.toString() != '' ?
          Image.network(
            '$imgUrl/profile_photo/${controller.profile.value.toString()}',
            width: 100,
            fit: BoxFit.cover,
          ).box.roundedFull.clip(Clip.antiAlias).make() :
          Image.asset(
            imgProfile2,
            width: 100,
            fit: BoxFit.cover,
          ).box.roundedFull.clip(Clip.antiAlias).make(),
          decoration: const BoxDecoration(
            color: primaryColor,
          ),
        ),
        ListTile(
          leading:const Icon(Icons.home),
          title:const Text('Home'),
          onTap: () async{
            Navigator.push(context, MaterialPageRoute(builder: (context)=> Home()));
          },
        ),
        ListTile(
          leading:const Icon(Icons.dashboard),
          title:const Text('DashBoard'),
          onTap: () async{
            Navigator.push(context, MaterialPageRoute(builder: (context)=> Dashboard()));
          },
        ),
        ListTile(
          leading:const Icon(Icons.account_tree),
          title:const Text('Tree'),
          onTap: () async{
            await teamController.getTreeIds(controller.userId.value.toString());
            Navigator.push(context, MaterialPageRoute(builder: (context)=> Tree(passUserid: controller.userId.value.toString(),)));
          },
        ),
        ExpansionTile(
          title:const Text('Wallet'),
          leading:const Icon(Icons.wallet),
          childrenPadding:const EdgeInsets.only(left: 60.0),
          children: [

            ListTile(
              title:const Text('WALLET'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const Withdraw()));
              },
            ),
            ListTile(
              title:const Text('Withdraw History'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const WithdrawHistory()));
              },
            ),
            ListTile(
              title:const Text('WALLET Transfer to Deposit'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)
                =>const IncomeToPurchaseTransfer()));
              },
            ),
            ListTile(
              title:const Text('Wallet to Purchase History'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)
                =>const IncomeToPurchaseTransferHistory()));
              },
            ),
            ListTile(
              title:const Text('WALLET PURCHASE'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)
                =>const Deposit()));
              },
            ),
            ListTile(
              title:const Text('WALLET HISTORY'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const DepositHistory()));
              },
            ),

          ],
        ),

        ExpansionTile(
          title:const Text('Team'),
          leading:const Icon(Icons.people_alt_outlined),
          childrenPadding:const EdgeInsets.only(left: 60.0),
          children: [

            ListTile(
              title:const Text('Level Team'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const LevelIndex()));
              },
            ),

            ListTile(
              title:const Text('Referral Team'),
              onTap: () {  Navigator.push(context, MaterialPageRoute(builder: (context)=>const ReferralTeam()));

              },
            ),

            ListTile(
              title:const Text('Referral Link'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const ReferralLink()));
              },
            ),

          ],
        ),
        ExpansionTile(
          title:const Text('Income'),
          leading:const Icon(Icons.currency_exchange_outlined),
          childrenPadding:const EdgeInsets.only(left: 60.0),
          children: [

            ListTile(
              title:const Text('Tourist Points'), //binary income
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const IncomeBinary()));
              },
            ),

            ListTile(
              title:const Text('Direct Incentive'), // referral income
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const IncomeReferral()));

              },
            ),

            ListTile(
              title:const Text('Weekly Incentive'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const IncomeWeekly()));
              },
            ),
            ListTile(
              title:const Text('Monthly Incentive'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const IncomeMonthly()));
              },
            ),
            ListTile(
              title:const Text('Yearly Incentive'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const IncomeYearly()));
              },
            ),

          ],
        ),

        ExpansionTile(
          title: const Text('Support'),
          leading:const Icon(Icons.chat),
          childrenPadding:const EdgeInsets.only(left: 60.0),
          children: [
            ListTile(
              title:const Text('Create Ticket'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const CreateMessage()));
              },
            ),
            ListTile(
              title:const Text('Inbox'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const ReceiveMessage()));
              },
            ),
            ListTile(
              title:const Text('Sent Messages'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const SentMessages()));
              },
            ),

          ],
        ),
        ExpansionTile(
          title: const Text('Setting'),
          leading:const Icon(Icons.settings),
          childrenPadding:const EdgeInsets.only(left: 60.0),
          children: [
            ListTile(
              title:const Text('Update Profile'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const UpdateProfile()));
              },
            ),
            ListTile(
              title:const Text('Update Account'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const UpdateAccount()));
              },
            ),
            ListTile(
              title:const Text('Change Password'),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>const ChangePassword()));
              },
            ),

          ],
        ),
        const Divider(),
        ListTile(
          leading:const Icon(Icons.self_improvement),
          title:const Text('About Us'),
          onTap: () {

          },
        ),
        ListTile(
          leading:const Icon(Icons.self_improvement),
          title:const Text('Tour Events'),
          onTap: () {

          },
        ),
        ListTile(
          leading:const Icon(Icons.exit_to_app),
          title:const Text('Logout'),
          onTap: () async{
           await authController.logout(context);
          },
        ),
      ],
    ),
  );
}

Widget textWithBox(Widget child) {
  return Container(
    padding: EdgeInsets.only(top: 4, bottom: 4, left: 13, right: 13),
    decoration: BoxDecoration(
      color: primaryColor, // Set the background color
      borderRadius: BorderRadius.circular(10),
    ),
    child: child, // Use the passed child widget here
  );
}
Widget priceText(price,{double size = 12}){
  return '\u{20B9} $price'
                    .text
                    .color(greenColor).fontWeight(FontWeight.w600)
                    .fontFamily(bold)
                    .size(size)
                    .make();
}

Widget mrpText(price){
  return  Text(
      '\u{20B9} $price',
      style:const TextStyle(
        color: redColor,
        fontFamily: bold,
        fontWeight: FontWeight.bold,
        fontSize: 12,
        decoration: TextDecoration.lineThrough, // Strike through
      ),);
}
appBarBack(context,title){
  return AppBar(
    backgroundColor: primaryColor,
    title:  Text(
      title,
      style: const TextStyle(color: Colors.white),
    ),
    leading: IconButton(
      icon: const Icon(Icons.arrow_back, color: Colors.white), // White back arrow
      onPressed: () {
        Navigator.pop(context);
      },
    ),
  );
}
Widget detailsCard({width, String? count, String? title}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        count!,
        style: const TextStyle(
            fontFamily: bold, color:secondColor, fontSize: 16,fontWeight: FontWeight.bold),
      ),
      const SizedBox(
        height: 5,
      ),
      Text(
        title!,
        style: const TextStyle(color: secondColor,fontFamily: regular),
      ),
    ],
  )
      .box
      .color(primaryColor).shadowSm
      .roundedSM
      .height(80)
      .width(width)
      .padding(const EdgeInsets.all(4))
      .make();
}

Widget exitDialog(context) {
  return Dialog(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          "Confirm",
          style: TextStyle(fontFamily: bold, fontSize: 18, color: darkFontGrey),
        ),
        const Divider(),
        const SizedBox(
          height: 10,
        ),
        const Text(
          "Are You Want to Exit?",
          style: TextStyle(fontFamily: bold, fontSize: 16, color: darkFontGrey),
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ourButton(
                color: primaryColor,
                onPress: () {
                  SystemNavigator.pop();
                },
                textColor: whiteColor,
                title: "Yes"),
            ourButton(
                color: primaryColor,
                onPress: () {
                  Navigator.pop(context);
                },
                textColor: whiteColor,
                title: "No"),
          ],
        )
      ],
    ).box.color(lightGrey).padding(const EdgeInsets.all(12)).roundedSM.make(),
  );
}


Widget customTextFiled({String? title, String? hint, controller, isPass}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      title!.text.color(Vx.black).fontFamily(semiBold).size(16).make(),
      5.heightBox,
      TextFormField(
        controller: controller,
        obscureText: isPass,
        decoration: InputDecoration(
            hintText: hint,
            helperStyle: TextStyle(
              fontFamily: semiBold,
              color: textFieldGrey,
            ),
            isDense: true,
            fillColor: lightGrey,
            filled: true,
            border: InputBorder.none,
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Vx.black),
            )),
      ),
      15.heightBox,
    ],
  );
}

Widget loadingIndicator() {
  return const Center(
    child:  CircularProgressIndicator(
      valueColor: AlwaysStoppedAnimation(primaryColor),
    ),
  );
}

Widget ourButton({onPress, color, textColor, String? title}) {
  return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.all(12.0),
      ),
      onPressed: onPress,
      child: title!.text.color(textColor).fontFamily(bold).make());
}


Widget homeButtons({width, height, icon, String? title, onPress}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Image.asset(
        icon,
        width: 26,
      ),
      10.heightBox,
      title!.text.fontFamily(semiBold).color(darkFontGrey).make(),
    ],
  ).box.rounded.white.size(width, height).shadowSm.make();
}

strTime(stringTime,type){
  int timeStamp = int.parse(stringTime.toString());
  DateTime time = DateTime.fromMillisecondsSinceEpoch(timeStamp * 1000);  // Convert to milliseconds
  String format = type==1 ?DateFormat('d-M-yyyy').format(time):DateFormat('yyyy-M-d H:m').format(time);
  return format;
}


