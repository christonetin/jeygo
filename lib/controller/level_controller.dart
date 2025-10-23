import '../../consts/consts.dart';
import 'package:http/http.dart' as http;

class LevelController extends GetxController {

  var userId = ''.obs;
  var isLoading = false.obs;
//Map<String, dynamic>? data;
  @override
  void onInit() async {
    SharedPreferences.getInstance().then((preferences) {
      userId.value = preferences.getString('userIdShared') ?? '';
    });
    super.onInit();
  }



  Future<List<Map<String, dynamic>>> landIncome()async{
    String uri = '${url}action.php';
    final response = await http.post(Uri.parse(uri), body: {
      'landIncome': '','userId': userId.toString()
    });
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      List<Map<String, dynamic>> dataList = data.cast<Map<String, dynamic>>();
      return dataList;
    } else {
      throw Exception('Failed to load data');
    }
  }


}
