import 'dart:io';

import 'package:jeyg/controller/team_controller.dart';

import '../../views/widgets.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:email_validator/email_validator.dart';
import '../../consts/consts.dart';
import 'package:http/http.dart' as http;


import '../views/home/home.dart';
import 'auth_controller.dart';
import 'biz_controller.dart';

class ProfileController extends GetxController {
  var authController = Get.put(AuthController());
  var userId = ''.obs;
 var isLoading = false.obs;
Map<String, dynamic>? data;

  var userIdController = TextEditingController().obs;
  var sponsorIdController = TextEditingController().obs;
  var nameController = TextEditingController().obs;
  var mobileController = TextEditingController().obs;
  var addressController = TextEditingController().obs;
  var cityController = TextEditingController().obs;
  var stateController = TextEditingController().obs;
  var postelController = TextEditingController().obs;
  var mailController = TextEditingController().obs;
  var joinDateController = TextEditingController().obs;
  var oldPass = TextEditingController().obs;
  var newPass = TextEditingController().obs;
  var confirmPass = TextEditingController().obs;
  var accNoController = TextEditingController().obs;
  var accNameController = TextEditingController().obs;
  var ifscController = TextEditingController().obs;
  var bankNameController = TextEditingController().obs;
  var branchController = TextEditingController().obs;
  var gpayController = TextEditingController().obs;
  var phonePeController = TextEditingController().obs;
  var upiIdController = TextEditingController().obs;
  var panNumberController = TextEditingController().obs;
  var purchaseWalletController = TextEditingController().obs;
  var walletController = TextEditingController().obs;


  var profileImgPath = ''.obs;
  var profile = ''.obs;

 var nameValidate = false.obs;
 var mobileValidate = false.obs;
   final RxBool mailValidate = false.obs;

     var oldPassvalidate = false.obs;
  var newPassValidate = false.obs;
  var confirmPassValidate = false.obs;


    @override
  void onInit() async {
    userId = authController.userId;
   await getUserData ();

    super.onInit();
  }


  Future<void>  changePasswordSubmit(context)async{
oldPass.value.text.isEmpty? oldPassvalidate.value = true : oldPassvalidate.value = false;
newPass.value.text.isEmpty? newPassValidate.value = true : newPassValidate.value = false;
confirmPass.value.text.isEmpty? confirmPassValidate.value = true : confirmPassValidate.value = false;

if(newPass.value.text==confirmPass.value.text)
{
   String uri = '${url}action.php';

    try {
      isLoading.value=true;
      var res = await http.post(Uri.parse(uri), body: {
        "checkOldPassword": '',
       'user_id': userId.value.toString(),
        "old_pass": oldPass.value.text,
      });
 var response = jsonDecode(res.body);

      if (response == 'true') {
 var res2 = await http.post(Uri.parse(uri), body: {
        "changePassword": '',
   'user_id': userId.value.toString(),
        "new_pass": newPass.value.text,
      });
       var response2 = jsonDecode(res2.body);
 if (response2 == 'true') {
   Navigator.push(context, MaterialPageRoute(builder: (context)=>Home()));
 VxToast.show(context,
            msg: 'Password Update Successfully',
            bgColor: Colors.green,
            textColor: whiteColor);
 }
 else{
   VxToast.show(context,
            msg: 'Something Wrong',
            bgColor: Colors.red,
            textColor: whiteColor);
 }
       
      } else {
        VxToast.show(context,
            msg: 'Wrong Old Password', bgColor: Colors.red, textColor: whiteColor);
      }

        isLoading.value=false;

    } catch (e) {
      print(e);
    }
  
}
else{
   VxToast.show(context,
            msg: 'Password Does not Match', bgColor: Colors.red, textColor: whiteColor);
}
  }

  Future<void> bankUpdate(context)async{

    String uri = '${url}action.php';
    var res = await http.post(Uri.parse(uri), body: {
      'bankUpdate': '',
      'user_id': userId.toString(),
      'acc_num': accNoController.value.text,
      'acc_name': accNameController.value.text,
      'ifsc': ifscController.value.text,
      'bank': bankNameController.value.text,
      'branch': branchController.value.text,
      'google_pay': gpayController.value.text,
      'phone_pe': phonePeController.value.text,
      'upi': upiIdController.value.text,
      'pan_number': panNumberController.value.text,

    });
    data = json.decode(res.body);

    if(data!['res']=='true'){

      Navigator.push(context, MaterialPageRoute(builder: (context)=> Home()));
      VxToast.show(context, msg: 'Successful Update',bgColor:greenColor,textColor: whiteColor);
    }
    else{
      VxToast.show(context, msg: 'Something Wrong',bgColor:redColor,textColor: whiteColor);
    }

  }

  Future<void> updateProfile(context)async{

   nameController.value.text.isEmpty? nameValidate.value = true: nameValidate.value = false;
 
   mailController.value.text.isEmpty? mailValidate.value = true: mailValidate.value = false;

if(mailController.value.text.isNotEmpty && mailController.value.text.isNotEmpty){
    String uri = '${url}action.php';
      var res = await http.post(Uri.parse(uri), body: {
        'updateProfile': '',
        'user_id': userId.value.toString(),
        'name': nameController.value.text.toString(),
        'mobile':mobileController.value.text.toString(),
        'address':addressController.value.text.toString(),
        'city':cityController.value.text.toString(),
        'state':stateController.value.text.toString(),
        'postel_code':postelController.value.text.toString(),
        'mail': mailController.value.text.toString(),


      });
    var data = json.decode(res.body);

      if(data!['res']=='true'){
      
 VxToast.show(context, msg: 'Profile Update Successfully',bgColor:greenColor,textColor: whiteColor);
      }
      else{
         VxToast.show(context, msg: 'Something Wrong',bgColor:redColor,textColor: whiteColor);
      }

}
 else{
         VxToast.show(context, msg: 'Fill Required Fileds',bgColor:redColor,textColor: whiteColor);
      }

}
    
      void validateEmail(String value) {
    mailValidate.value = value.isEmpty || !EmailValidator.validate(value);
  }

   Future<void> uploadProfileImage(context) async {
      if(profileImgPath.value != ''){
    String uri = '${url}action.php';
    var uploadurl = Uri.parse(uri);
    try{
        isLoading.value=true;
       List<int> imageBytes = uploadimage!.readAsBytesSync();
      String baseimage = base64Encode(imageBytes);
      var response = await http.post(uploadurl, body: {
        'image': baseimage,
        'uploadProfileImage': '',
        'user_id': userId.toString(),
      });
       if (response.statusCode == 200) {
        var jsondata = json.decode(response.body);
        if (jsondata["error"]) {
          VxToast.show(context,
            msg: 'Something Wrong',
            bgColor: Colors.red,
            textColor: whiteColor);
        } else {

            profile.value=jsondata["msg"];
          VxToast.show(context,
            msg: 'Profile Updated',
            bgColor: Colors.green,
            textColor: whiteColor);
        }
      } else {
         VxToast.show(context,
            msg: 'Server Error',
            bgColor: Colors.red,
            textColor: whiteColor);
      }
        isLoading.value=false;
    }

    
     catch (e) {
      print("Error during converting to Base64");
    }
      }
      else{
         VxToast.show(context,
            msg: 'Choose File First',
            bgColor: Colors.red,
            textColor: whiteColor);
      }

  }

      File? uploadimage;
  Future<void> changeImage(context) async {
    try {
      final img = await ImagePicker()
          .pickImage(source: ImageSource.gallery, imageQuality: 70);
      if (img == null) return;
      profileImgPath.value = img.path;
        uploadimage = File(img.path);
    } on PlatformException catch (e) {
      VxToast.show(context, msg: e.toString());
    }
  }
  var totalDepositAmount=0.obs,totalWithdrawAmount=0.obs,rebirthIds=0.obs;
  Future<void> getDashBoard() async {
    String uri = '${url}action.php';
    var res = await http.post(Uri.parse(uri), body: {
      "getDashBoard": '',
      "user_id": userId.value.toString(),
    });


    if (res.body.isNotEmpty) {
      try {
        var data = json.decode(res.body);
        totalDepositAmount.value = int.tryParse(data['total_deposit'].toString()) ?? 0;
        totalWithdrawAmount.value = int.tryParse(data['total_withdraw'].toString()) ?? 0;
        rebirthIds.value = int.tryParse(data['rebirth_ids'].toString()) ?? 0;
        var bizController=Get.put(BizController());
        bizController.getTreeDetails();
      } catch (e) {
        print("JSON decode error: $e");
      }
    } else {
      print("Empty response from server!");
    }
  }




var name="".obs,mobile="".obs,mail="".obs,isBusiness=''.obs,refCount=0.obs,levelCount=0.obs,purchaseWallet=0.0.obs,totalIncome=0.0.obs,wallet=0.0.obs,levelIncome=0.0.obs,referralIncome=0.0.obs,binaryIncome=0.0.obs,totalFD=0.0.obs;

  Future<void> getUserData () async {
    String uri = '${url}action.php';
      var res = await http.post(Uri.parse(uri), body: {
        "getUserData": '',
        "user_id": userId.value.toString(),
      });

    var  data = json.decode(res.body);

 if (data != null) {
   await getDashBoard ();

   isBusiness.value =data!['is_business'] ?? '';
   userIdController.value.text = data!['user_id'] ?? '';
   sponsorIdController.value.text = data!['sponsor_id'] ?? '';
   nameController.value.text = data!['name'] ?? '';
   mobileController.value.text = data!['mobile'] ?? '';
   addressController.value.text = data!['address'] ?? '';
   cityController.value.text = data!['city'] ?? '';
   stateController.value.text = data!['state'] ?? '';
   postelController.value.text = data!['postel_code'] ?? '';
   mailController.value.text = data!['mail'] ?? '';
   joinDateController.value.text = strTime(data!['jdate'] ?? '', 1).toString();
   profile.value = data!['profile_pic'] ?? '';
   accNoController.value.text = data!['acc_num'] ?? '';
   accNameController.value.text = data!['acc_name'] ?? '';
   ifscController.value.text = data!['ifsc'] ?? '';
   bankNameController.value.text = data!['bank'] ?? '';
   branchController.value.text = data!['branch'] ?? '';
   gpayController.value.text = data!['google_pay'] ?? '';
   phonePeController.value.text = data!['phone_pe'] ?? '';
   upiIdController.value.text = data!['upi'] ?? '';
   panNumberController.value.text = data!['pan_number'] ?? '';
   purchaseWalletController.value.text = data!['purchase_wallet'] ?? '';
   walletController.value.text = data!['wallet'] ?? '';
   name.value = data!['name'] ?? '';
   mail.value = data!['mail'] ?? '';
   mobile.value = data!['mobile'] ?? '';

        totalIncome.value = double.tryParse(data!['total_income'] ?? '0') ?? 0;
        levelIncome.value = double.tryParse(data!['level_income'] ?? '0') ?? 0;
        referralIncome.value = double.tryParse(data!['ref_income'] ?? '0') ?? 0;
        binaryIncome.value = double.tryParse(data!['binary_income'] ?? '0') ?? 0;
        totalFD.value = double.tryParse(data!['fd'] ?? '0') ?? 0;

        refCount.value = int.tryParse(data!['ref_count'] ?? '0') ?? 0;
        levelCount.value = int.tryParse(data!['level_count'] ?? '0') ?? 0;
   var teamController=Get.put(TeamController());
   teamController.getTreeIds(userId.value.toString()); // load data for this user

      }
   
  }


  var userNames = <String, String>{}.obs; // Map to store names by ID

  Future<void> loadUserName(String passId) async {
    try {
      // Don't set global isLoading since multiple loads can happen
      String uri = '${url}action.php';
      var res = await http.post(Uri.parse(uri), body: {
        "getUserData": '',
        "user_id": passId, // Use the passed ID, not userId.value
      });
      var data = json.decode(res.body);
      userNames[passId] = data['name'] ?? 'Not found';
    } catch (e) {
      userNames[passId] = 'Error';
    }
  }

  // Helper method to check if a specific ID is loading
  bool isLoadingId(String id) {
    return !userNames.containsKey(id);
  }


    }