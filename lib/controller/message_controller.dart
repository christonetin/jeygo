
import '../views/message/receive_message.dart';

import '../../consts/consts.dart';
import 'auth_controller.dart';
import 'package:http/http.dart' as http;
class MessageController extends GetxController {
  var authController = Get.put(AuthController());
  var userId = ''.obs;
  var isLoading = false.obs;
  var subjectController = TextEditingController().obs;
  var descriptionController = TextEditingController().obs;
  var  subjectValidate= false.obs;
  var notificationCont="0".obs;

  @override
  void onInit() async {
    super.onInit();
    userId = authController.userId;
    getNotification();
  }

  notificationClear(context)async{
    String uri = '${url}action.php';
    var res = await http.post(Uri.parse(uri), body: {
      'user_id': userId.value,
      'notificationClear': '',

    });

    var data = jsonDecode(res.body);
   if(data['res']=='true')
     {
       Navigator.push(context, MaterialPageRoute(builder: (context)=>ReceiveMessage()));
     }
   else{
     VxToast.show(context, msg: 'Something Wrong',bgColor: redColor,textColor: whiteColor);
   }
  }
  getNotification()async{
    String uri = '${url}action.php';
    var res = await http.post(Uri.parse(uri), body: {
      'user_id': userId.value,
      'getNotification': '',

    });

    var data = jsonDecode(res.body);
    notificationCont.value= data['res'].toString() ;

  }
  Future<List<Map<String, dynamic>>> receiveMessages()async{
    String uri = '${url}action.php';
    final response = await http.post(Uri.parse(uri), body: {
      'receiveMessages': '','userId': userId.toString()
    });
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      List<Map<String, dynamic>> dataList = data.cast<Map<String, dynamic>>();
      return dataList;
    } else {
      throw Exception('Failed to load data');
    }
  }

  Future<List<Map<String, dynamic>>> sentMessages()async{
    String uri = '${url}action.php';
    final response = await http.post(Uri.parse(uri), body: {
      'sentMessages': '','userId': userId.toString()
    });
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      List<Map<String, dynamic>> dataList = data.cast<Map<String, dynamic>>();
      return dataList;
    } else {
      throw Exception('Failed to load data');
    }
  }

  createMessage(context)async{
    subjectController.value.text.isEmpty ? subjectValidate.value=true : subjectValidate.value=false;

   if(subjectController.value.text.isNotEmpty){
     String uri = '${url}action.php';
     var res = await http.post(Uri.parse(uri), body: {
       'user_id': userId.value,
       'createMessage': '',
       'subject': subjectController.value.text,
       'message': descriptionController.value.text,
     });
     var data = jsonDecode(res.body);

     if(data['res']=='true'){
       VxToast.show(context, msg: 'Message Sent Successfully',bgColor: greenColor,textColor: whiteColor);
     }
     else{
       VxToast.show(context, msg: 'Something Wrong',bgColor: redColor,textColor: whiteColor);
     }
   }
   else{
     VxToast.show(context, msg: 'Fill Subject Filed',bgColor: redColor,textColor: whiteColor);
   }

  }
}