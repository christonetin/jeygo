import 'dart:io';

import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../../consts/consts.dart';
import 'package:http/http.dart' as http;

import '../views/biz/history/income_to_purchase_transfer_history.dart';
import '../views/biz/history/withdraw_history.dart';
import 'auth_controller.dart';
import 'profile_controller.dart';



class WalletController extends GetxController {
  var authController = Get.put(AuthController());
  var profileController = Get.put(ProfileController());
  var withdrawAmountController = TextEditingController().obs;
  var tdsController = TextEditingController().obs;
  var netAmountController = TextEditingController().obs;
  var  referranceController= TextEditingController().obs;
  var  amountController= TextEditingController().obs;
  var userId = ''.obs;

  var isLoading = false.obs;
  var withdrawAmountValidate = false.obs;
  var depositProofpath = ''.obs;

  Map<String, dynamic>? data;


  @override
  void onInit() async {
    userId = authController.userId;
    super.onInit();
  }


  File? uploadimage;
  changeImage(context) async {
    try {
      final img = await ImagePicker()
          .pickImage(source: ImageSource.gallery, imageQuality: 70);
      if (img == null) return;
      depositProofpath.value = img.path;
      uploadimage = File(img.path);
    } on PlatformException catch (e) {
      VxToast.show(context, msg: e.toString());
    }
  }

  Future<void> deposit(context)async{
    if(depositProofpath.value != ''){
      String uri = '${url}action.php';
      var uploadUrl = Uri.parse(uri);
      List<int> imageBytes = uploadimage!.readAsBytesSync();
      String baseImage = base64Encode(imageBytes);
      var res = await http.post(uploadUrl, body: {
        'image': baseImage,
        'amount':amountController.value.text.toString(),
        'ref_id':referranceController.value.text.toString(),
        'deposit': '',
        'user_id': userId.value.toString(),
      });
      print("deposit ${res.body}");
     var data = jsonDecode(res.body);
      if(data!['res']=='true'){
        profileController.onInit();
        VxToast.show(context, msg: 'Deposit Successfully',bgColor: greenColor,textColor: whiteColor);

      }
      else{
        VxToast.show(context, msg: 'Somthing Wrong',bgColor: redColor,textColor: whiteColor);
      }
    }
    else{
      VxToast.show(context,
          msg: 'Choose File First',
          bgColor: Colors.red,
          textColor: whiteColor);
    }
  }

  Future<void> incomeToPurchaseTransfer(context,walletAmount )async{

    int walletAmountValue = int.parse(walletAmount);
    int withdrawAmountValue;
    if (withdrawAmountController.value.text.isEmpty) {
      withdrawAmountValue = 0; // Set to 0 if empty
    } else {
      withdrawAmountValue = int.parse(withdrawAmountController.value.text); // Parse the integer if not empty
    }

    withdrawAmountValue==500 ? withdrawAmountValidate.value=true : withdrawAmountValidate.value=false;
    if(withdrawAmountValue>500){
      if(walletAmountValue>=withdrawAmountValue){

        String uri = '${url}action.php';
        var res = await http.post(Uri.parse(uri), body: {
          'user_id': userId.toString(),
          'withdraw_amount': withdrawAmountValue.toString(),
          'tds':tdsController.value.text.toString(),
          'incomeToPurchaseTransfer': '',
        });
        var data = jsonDecode(res.body);
        if(data!['res']=='need_repurchase'){
          profileController.onInit();
          VxToast.show(context, msg: 'Need Monthly Repurchase ',bgColor: Colors.yellow,textColor: Colors.black);
        }
        else if(data!['res']=='minimum_withdraw'){
          profileController.onInit();
          VxToast.show(context, msg: 'Need Minimum  Above 500 Rs',bgColor: Colors.yellow,textColor: Colors.black);
        }
        else if(data!['res']=='true'){
          profileController.onInit();
          VxToast.show(context, msg: 'Transfer Successfully',bgColor:
          greenColor,textColor: whiteColor);
          Navigator.push(context, MaterialPageRoute(builder: (context)=>const IncomeToPurchaseTransferHistory()));
        }
        else{
          VxToast.show(context, msg: 'Something Wrong',bgColor: redColor,textColor: whiteColor);
        }

      }
      else{
        VxToast.show(context, msg: 'Insufficient Balance',bgColor: redColor,textColor: whiteColor);
      }
    }
    else{
      VxToast.show(context, msg: 'Minimum Withdraw 500 Rs Above',bgColor: redColor,textColor: whiteColor);
    }
  }

  Future<List<Map<String, dynamic>>> incomeToPurchaseHistory()async{
    String uri = '${url}action.php';
    final response = await http.post(Uri.parse(uri), body: {
      'incomeToPurchaseHistory': '','userId': userId.toString()
    });
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      List<Map<String, dynamic>> dataList = data.cast<Map<String, dynamic>>();
      return dataList;
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<void> withdraw(context,walletAmount )async{

    int walletAmountValue = int.parse(walletAmount);
    int withdrawAmountValue;
    if (withdrawAmountController.value.text.isEmpty) {
      withdrawAmountValue = 0; // Set to 0 if empty
    } else {
      withdrawAmountValue = int.parse(withdrawAmountController.value.text); // Parse the integer if not empty
    }


    withdrawAmountValue==500 ? withdrawAmountValidate.value=true : withdrawAmountValidate.value=false;
    if(withdrawAmountValue>500){
      if(walletAmountValue>=withdrawAmountValue){

        String uri = '${url}action.php';
        var res = await http.post(Uri.parse(uri), body: {
          'user_id': userId.toString(),
          'withdraw_amount': withdrawAmountValue.toString(),
          'tds':tdsController.value.text.toString(),
          'withdraw_wallet': '',
        });

       var data = jsonDecode(res.body);
        if(data!['res']=='need_repurchase'){
          profileController.onInit();
          VxToast.show(context, msg: 'Need Monthly Repurchase ',bgColor: Colors.yellow,textColor: Colors.black);
        }
        else if(data!['res']=='minimum_withdraw'){
          profileController.onInit();
          VxToast.show(context, msg: 'Need Minimum Withdraw Above 500 Rs',bgColor: Colors.yellow,textColor: Colors.black);
        }
        else if(data!['res']=='true'){
            profileController.onInit();
          VxToast.show(context, msg: 'Withdraw Successfully',bgColor: greenColor,textColor: whiteColor);
            Navigator.push(context, MaterialPageRoute(builder: (context)=>const WithdrawHistory()));
        }
        else{
          VxToast.show(context, msg: 'Something Wrong',bgColor: redColor,textColor: whiteColor);
        }

      }
      else{
        VxToast.show(context, msg: 'Insufficient Balance',bgColor: redColor,textColor: whiteColor);
      }
    }
    else{
      VxToast.show(context, msg: 'Minimum Withdraw 500 Rs Above',bgColor: redColor,textColor: whiteColor);
    }
  }

  tdsCheck(value){
    double tds = (double.parse(value))*0;
    double netamount = (double.parse(value))-tds;
    tdsController.value.text=tds.toString();
    netAmountController.value.text=netamount.toString();
  }

}
