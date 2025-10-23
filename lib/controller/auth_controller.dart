import '../views/home/home.dart';
import 'profile_controller.dart';
import '../../consts/consts.dart';
import 'package:http/http.dart' as http;

import '../views/auth_screen/login_screen.dart';
import '../views/auth_screen/welcome_screen.dart';
import '../views/biz/dash_board.dart';
import 'app_controller.dart';

class AuthController extends GetxController {
 var appController = Get.put(AppController());

  var userId = ''.obs;
  var isLoading = false.obs,agreeTerms = false.obs;
  var mobileController = TextEditingController().obs,passwordController =
      TextEditingController().obs,sponsorIdController = TextEditingController
    ().obs,userIdController = TextEditingController().obs,
      activateUserIdController = TextEditingController().obs,nameController =
      TextEditingController().obs,emailController = TextEditingController().obs;

  var mobileValidate = false.obs, passwordValidate = false.obs, userIdValidate = false.obs,sponsorIdValidate = false.obs,nameValidate = false.obs,mailValidate = false.obs;

  var sponsorName  = "".obs;
  var userName = "".obs;
  @override
  void onInit() async {
    super.onInit();
    SharedPreferences.getInstance().then((preferences) {
      userId.value = preferences.getString('userIdShared') ?? '';
    });
    Get.lazyPut(() => ProfileController());
  }

 Future<void>  registerUser(context)async{

    nameController.value.text.isEmpty ? nameValidate.value=true : nameValidate.value=false;
    sponsorIdController.value.text.isEmpty ? sponsorIdValidate.value=true : sponsorIdValidate.value=false;
    mobileController.value.text.isEmpty ? mobileValidate.value=true : mobileValidate.value=false;
    emailController.value.text.isEmpty ? mailValidate.value=true : mailValidate.value=false;
    passwordController.value.text.isEmpty ? passwordValidate.value=true : passwordValidate.value=false;

    if(nameController.value.text.isNotEmpty  && sponsorIdController.value.text.isNotEmpty && mobileController.value.text.isNotEmpty && emailController.value.text.isNotEmpty && passwordController.value.text.isNotEmpty ){


      String uri = '${url}action.php';
      var res = await http.post(Uri.parse(uri), body: {
        'sponsor_id': sponsorIdController.value.text,
        'name': nameController.value.text,
        'mobile': mobileController.value.text,
        'mail': emailController.value.text,
        'password': passwordController.value.text,
        'registerUser': '',
      });
     var data = jsonDecode(res.body);

      if(data!['res']=='wrong_sponsor'){
        VxToast.show(context, msg: 'Wrong Sponsor Id',bgColor: redColor,textColor: whiteColor);
      }
      else if(data!['res']=='mobile_exist'){
        VxToast.show(context, msg: 'Mobile Number Already Exist',bgColor: redColor,textColor: whiteColor);
      }
      else{
        VxToast.show(context, msg: 'Register Successfully',bgColor: greenColor,textColor: whiteColor);
        Navigator.push(context, MaterialPageRoute(builder: (context)=>WelcomeScreen(userId: data!['user_id'],password: data!['password'],name: data!['name'] ,sponsorId:data!['sponsor_id'] ,joinDate: data!['join_date'] )));


      }
    }
    else {
      VxToast.show(context, msg: 'Fill All Fileds',bgColor: redColor,textColor: whiteColor);
    }

  }

 Future<void>  userIdToName(context,userid)async{
    isLoading.value=true;
    String uri = '${url}action.php';
    var res = await http.post(Uri.parse(uri), body: {
      'user_id': userid.toString(),
      'userIdToName': '',
    });

    var response = jsonDecode(res.body);
    if (response == 'not_exit') {
      VxToast.show(context, msg: 'User ID Id Not Exist',bgColor: redColor,textColor: whiteColor);
    } else {
      userName.value="User Name : ${response.toString()}";

    }
    isLoading.value=false;
  }

 Future<void>  checkSponsorId(context)async{
    isLoading.value=true;
    String uri = '${url}action.php';
    var res = await http.post(Uri.parse(uri), body: {
      'user_id': sponsorIdController.value.text,
      'checkSponsorId': '',
    });

    var response = jsonDecode(res.body);
    if (response == 'not_exit') {
      VxToast.show(context, msg: 'Sponsor Id Not Exist',bgColor: redColor,textColor: whiteColor);
    } else {
      sponsorName.value="Sponsor Name : ${response.toString()}";

    }
    isLoading.value=false;
  }

  logout(context)async{
    userId.value = '';
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('userIdShared');
    Navigator.push(
        context, MaterialPageRoute(builder: (context) =>const LoginScreen()));
  }

 Future<void> loginUser(context)async{
    mobileController.value.text.isEmpty ? mobileValidate.value=true : mobileValidate.value=false;
    passwordController.value.text.isEmpty ? passwordValidate.value=true : passwordValidate.value=false;
    if(passwordController.value.text.isNotEmpty && passwordController.value.text.isNotEmpty){

      String uri = '${url}action.php';
      isLoading.value=true;
      var res = await http.post(Uri.parse(uri), body: {
        'user_id': userIdController.value.text,
        'password': passwordController.value.text,
        'loginUser': '',
      });

      var data = jsonDecode(res.body);
      if (data['res'] == 'wrong_details') {
        VxToast.show(context, msg: 'Wrong Details',bgColor: redColor,textColor: whiteColor);
      }
      else if(data['res'] == 'not_activated'){
        VxToast.show(context, msg: 'Id Not activated',bgColor: Colors.yellow,
            textColor:
        Colors.black);
      }
      else if(data['res'] == 'query_error'){
        VxToast.show(context, msg: 'Query Error',bgColor: redColor,
            textColor:
            whiteColor);
      }
      else if(data['res'] == 'true') {
        // ignore: use_build_context_synchronously
        SharedPreferences preferences = await SharedPreferences.getInstance();
        preferences.setString('userIdShared', data['user_id'].toString());
        userId.value = preferences.getString('userIdShared')!;
        var profileController = Get.put(ProfileController());
       await profileController. getUserData();
        // ignore: use_build_context_synchronously
        VxToast.show(context, msg: 'Login Successfully',bgColor:greenColor,textColor: whiteColor);
       await appController.getBanners();
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) =>  Home()),
        );
      }
      else{
        VxToast.show(context, msg: 'Something Wrong',bgColor: redColor,
            textColor:
            whiteColor);
      }
    }
    else {
      VxToast.show(context, msg: 'Fill All Filed',bgColor: redColor,textColor: whiteColor);
    }

    isLoading.value=false;
  }

}
