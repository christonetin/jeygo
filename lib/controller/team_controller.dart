import 'package:flutter/services.dart';

import '../../consts/consts.dart';
import 'package:http/http.dart' as http;

import 'auth_controller.dart';




class TeamController extends GetxController {
  var authController = Get.put(AuthController());
  var userId = ''.obs;
  var isLoading = false.obs;
  var referLinkController = TextEditingController().obs;
  var referIdController = TextEditingController().obs;
  Map<String, dynamic>? data;
  @override
  void onInit() async {
    userId = authController.userId;
    super.onInit();
  }

  loadDatasController(context)async{
    referLinkController.value.text = "https://$urlLink/user/reg.php?id=${userId
        .value}";
  }

  loadDatasController2(context)async{
    referIdController.value.text = userId.value;
  }



  copyToClipboard(context) {
    Clipboard.setData(ClipboardData(text: referLinkController.value.text)).then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content:  Text('Copy Link Successfully'),backgroundColor: greenColor,),
      );
    });
  }

  copyToClipboard2(context) {
    Clipboard.setData(ClipboardData(text: referIdController.value.text)).then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content:  Text('Copy Id Successfully'),backgroundColor: greenColor,),
      );
    });
  }
  var autoLevel_1 =0.obs, autoLevel_2 =0.obs, autoLevel_3 =0.obs  ;
  var  autoLevel_1income=0.obs, autoLevel_2income=0.obs, autoLevel_3income=0.obs;
  autofillLevelTable () async {
    String uri = '${url}action.php';
    var res = await http.post(Uri.parse(uri), body: {
      'autofillLevelTable': '',
      'userId': userId.toString()
    });
    data = json.decode(res.body);

    if (data != null) {

      autoLevel_1.value= int.tryParse(data!['level_1']?.toString() ?? '0') ?? 0;
      autoLevel_2.value= int.tryParse(data!['level_2']?.toString() ?? '0') ?? 0;
      autoLevel_3.value= int.tryParse(data!['level_3']?.toString() ?? '0') ?? 0;

      autoLevel_1income.value = int.tryParse(data!['level_1_income']?.toString() ?? '0') ?? 0;
      autoLevel_2income.value = int.tryParse(data!['level_2_income']?.toString() ?? '0') ?? 0;
      autoLevel_3income.value = int.tryParse(data!['level_3_income']?.toString() ?? '0') ?? 0;

    }

  }


  var level_1 =0.obs,level_2 =0.obs,level_3 =0.obs,level_4 =0.obs,level_5 =0.obs,level_6 =0.obs,level_7 =0.obs,level_8 =0.obs,level_9 =0.obs,level_10 =0.obs  ;
  var level_1income=0.obs,level_2income=0.obs,level_3income=0.obs,level_4income=0.obs,level_5income=0.obs,level_6income=0.obs,level_7income=0.obs,level_8income=0.obs,level_9income=0.obs,level_10income=0.obs;
 levelTable () async {
    String uri = '${url}action.php';
    var res = await http.post(Uri.parse(uri), body: {
      'levelTable': '',
      'userId': userId.toString()
    });
    data = json.decode(res.body);

    if (data != null) {

      level_1.value= int.tryParse(data!['level_1']?.toString() ?? '0') ?? 0;
      level_2.value= int.tryParse(data!['level_2']?.toString() ?? '0') ?? 0;
      level_3.value= int.tryParse(data!['level_3']?.toString() ?? '0') ?? 0;
      level_4.value= int.tryParse(data!['level_4']?.toString() ?? '0') ?? 0;
      level_5.value= int.tryParse(data!['level_5']?.toString() ?? '0') ?? 0;
      level_6.value= int.tryParse(data!['level_6']?.toString() ?? '0') ?? 0;
      level_7.value= int.tryParse(data!['level_7']?.toString() ?? '0') ?? 0;
      level_8.value= int.tryParse(data!['level_8']?.toString() ?? '0') ?? 0;
      level_9.value= int.tryParse(data!['level_9']?.toString() ?? '0') ?? 0;
      level_10.value= int.tryParse(data!['level_10']?.toString() ?? '0') ?? 0;
      level_1income.value = int.tryParse(data!['level_1_income']?.toString() ?? '0') ?? 0;
      level_2income.value = int.tryParse(data!['level_2_income']?.toString() ?? '0') ?? 0;
      level_3income.value = int.tryParse(data!['level_3_income']?.toString() ?? '0') ?? 0;
      level_4income.value = int.tryParse(data!['level_4_income']?.toString() ?? '0') ?? 0;
      level_5income.value = int.tryParse(data!['level_5_income']?.toString() ?? '0') ?? 0;
      level_6income.value = int.tryParse(data!['level_6_income']?.toString() ?? '0') ?? 0;
      level_7income.value = int.tryParse(data!['level_7_income']?.toString() ?? '0') ?? 0;
      level_8income.value = int.tryParse(data!['level_8_income']?.toString() ?? '0') ?? 0;
      level_9income.value = int.tryParse(data!['level_9_income']?.toString() ?? '0') ?? 0;
      level_10income.value = int.tryParse(data!['level_10_income']?.toString() ?? '0') ?? 0;
    }

  }

  Future<List<Map<String, dynamic>>> levelTeam()async{
    String uri = '${url}action.php';
    final response = await http.post(Uri.parse(uri), body: {
      'levelTeam': '','userId': userId.toString()
    });
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      List<Map<String, dynamic>> dataList = data.cast<Map<String, dynamic>>();
      return dataList;
    } else {
      throw Exception('Failed to load data');
    }
  }
  Future<List<Map<String, dynamic>>> referralTeam()async{
    String uri = '${url}action.php';
    final response = await http.post(Uri.parse(uri), body: {
      'referralTeam': '','userId': userId.toString()
    });
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      List<Map<String, dynamic>> dataList = data.cast<Map<String, dynamic>>();
      return dataList;
    } else {
      throw Exception('Failed to load data');
    }
  }

var left=''.obs,right=''.obs;
var leftOne=''.obs,leftTwo=''.obs;
var rightOne=''.obs,rightTwo=''.obs;
  Future<void> getTreeIds(passUserId)async{
    String uri = '${url}action.php';
    var res = await http.post(Uri.parse(uri), body: {
      'getTreeIds': '','user_id': passUserId.toString()
    });

   var data = json.decode(res.body);
    left.value=data['left'].toString();
    right.value=data['right'].toString();
    leftOne.value=data['left1'].toString();
    leftTwo.value=data['left2'].toString();
    rightOne.value=data['right1'].toString();
    rightTwo.value=data['right2'].toString();
  }



}
