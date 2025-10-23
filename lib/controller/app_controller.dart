import 'package:share_plus/share_plus.dart';

import '../../consts/consts.dart';
import 'package:http/http.dart' as http;

class AppController extends GetxController {
  
  var currentNavIndex = 0.obs;

  @override
  void onInit() async {
    super.onInit();
    getBanners();
    getAppData();
  }
var upiApi=''.obs;
  void shareLink(String url){
    Share.share(url);
  }
  var saltPayU=''.obs,keyPayU=''.obs,qrCode=''.obs,appName=''.obs, appVersion=''.obs,mail=''.obs,mobile=''.obs,googlePay=''.obs,phonePe=''.obs,payTm=''.obs,accNum=''.obs,accName=''.obs,ifsc=''.obs,bank=''.obs,branch=''.obs;
   getAppData()async{
    String uri = '${url}action.php';
    var res = await http.post(Uri.parse(uri), body: {
      "getAppData": '',
    });

    var data=jsonDecode(res.body);
    googlePay.value=data['gpay'].toString();
    phonePe.value=data['phone_pe'].toString();
    accName.value=data['acc_name'].toString();
    accNum.value=data['acc_no'].toString();
    ifsc.value=data['ifsc'].toString();
    bank.value=data['bank'].toString();
    branch.value=data['branch'].toString();
    appName.value=data['app_name'].toString();
    mobile.value=data['mobile'].toString();
    mail.value=data['mail'].toString();
    appVersion.value=data['app_version'].toString();
    qrCode.value=data['qr_code'].toString();
    keyPayU.value=data['key_payu'].toString();
    saltPayU.value=data['salt_payu'].toString();

  }

  Future<void> getAppDetails()async{
    String uri = '${url}action.php';
    var res = await http.post(Uri.parse(uri), body: {
      "getAppDetails": '',
    });
  var  data = json.decode(res.body);

    upiApi.value =data!['merchant_upigateway'] ?? '';
  }

  var bannerList = <Map<String, dynamic>>[].obs;
  Future<void> getBanners() async {

    String uri = '${url}action.php';
    final response = await http.post(Uri.parse(uri), body: {
      'getBanners': '',
    });

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);

      bannerList.value = data.cast<Map<String, dynamic>>();

    } else {
      throw Exception('Failed to load data: ${response.body}');
    }
  }


}