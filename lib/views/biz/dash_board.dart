
import '../../controller/biz_controller.dart';
import '../biz/team/referral_team.dart';

import '../../views/biz/history/withdraw_history.dart';
import '../../views/biz/wallet/deposit.dart';
import '../../views/biz/wallet/withdraw.dart';
import '../../controller/app_controller.dart';
import '../../consts/consts.dart';
import '../../controller/profile_controller.dart';
import '../widgets.dart';
import 'history/deposit_history.dart';




class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {

    var profileController =Get.put(ProfileController());
    var appController = Get.put(AppController());
      var   bizController=Get.put(BizController());
    appController.getBanners();

    return Scaffold(
      backgroundColor: whiteColor,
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
                20.heightBox,
              "Welcome Mr/Mrs ${profileController.name.value.toString()}".text.bold.make(),

              5.heightBox,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  dashboardBox(context,profileController.totalIncome.value,"Total Income",Icon(Icons.add_card)),
                  dashboardBox(context,profileController.walletController.value.text.toString(),
                      "Wallet",Icon(Icons.wallet),navigator: Withdraw()),
                ],
              ),
          
              20.heightBox,
          
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  dashboardBox(context,profileController.binaryIncome.value,"Tourist Points",Icon(Icons.account_tree_rounded),navigator: DepositHistory()),
                  dashboardBox(context, profileController.referralIncome.value, "Incentive", Icon(Icons.people),navigator: DepositHistory()),
          
                ],
              ),
              20.heightBox,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  dashboardBox(context,profileController.totalFD.value,"Total FD",Icon(Icons.account_tree_rounded),navigator: DepositHistory()),
                  dashboardBox(context, "0", "Week incentive", Icon(Icons.people), navigator: DepositHistory())
                ],
              ),
              20.heightBox,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  dashboardBox(context,"0","Month Incentive",Icon(Icons.account_tree_rounded),navigator: DepositHistory()),
                  dashboardBox(context, "0", "Yearly Incentive", Icon(Icons.people), navigator: DepositHistory()),
                ],
              ),
              20.heightBox,

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  dashboardBox(context,profileController.totalDepositAmount.value,"Deposit",Icon(Icons.account_balance_wallet_outlined),navigator: DepositHistory()),
                  dashboardBox(context,profileController.totalWithdrawAmount.value,"Withdraw",Icon(Icons.currency_rupee),navigator: WithdrawHistory()),
                ],
              ),
              20.heightBox,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  dashboardBox(context,profileController.purchaseWalletController.value.text.toString(),"Purchase Wallet",Icon(Icons.account_balance_wallet_outlined),navigator: Deposit()),
                  dashboardBox(context,profileController.refCount.value,"Referral Team",Icon(Icons.currency_rupee),navigator: ReferralTeam(),isCurrency: false),
                ],
              ),
              20.heightBox,


              Table(
                border: TableBorder.all(color: Colors.black, width: 1),
                columnWidths: const {
                  0: FlexColumnWidth(1),
                  1: FlexColumnWidth(1),
                },
                children: [

                TableRow(
                    decoration: BoxDecoration(color: Colors.blueGrey),
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("Business Details", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                      ),
                    ]
                ),
                   TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("Left Team"),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(bizController.leftTeam.value.toString()),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("Right Team"),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(bizController.rightTeam.value.toString()),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("Left Carry"),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(bizController.leftCarry.value.toString()),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("Right Carry"),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(bizController.rightCarry.value.toString()),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("Left TP"),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(bizController.leftBusiness.value.toString()),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("RIGHT TP"),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(bizController.rightBusiness.value.toString()),
                      ),
                    ],
                  ),

              ],).box.padding(EdgeInsets.all(20)).white.shadowSm.make()
            ],
          ),
        ),
      ),
    );
  }
}

Widget dashboardBox( context,income,String title , icon,{bool isCurrency = true,navigator}){
  return  Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      15.heightBox,
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(children: [
      if (isCurrency) currency.box.make(),
            "$income".text.bold.color(Vx.white).size(20).make(),
          ],),

        ],
      ),
      15.heightBox,
      title.text.bold.size(18).color(Vx.white).make(),
      15.heightBox,
    ],
  )
      .box
      .white
      .roundedSM.color(primaryColor)
      .height(110)
      .width(MediaQuery.of(context).size.width / 2.3)
      .padding(const EdgeInsets.all(4)).shadow
      .make().onTap((){
    if (navigator != null){
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => navigator!),
      );
    }
  });
}

