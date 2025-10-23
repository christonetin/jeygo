
import 'package:jeyg/controller/team_controller.dart';

import '../views/auth_screen/welcome_screen.dart';
import '../views/biz/dash_board.dart';
import '../views/home/home.dart';
import 'profile_controller.dart';
import '../../consts/consts.dart';
import 'auth_controller.dart';
import 'package:http/http.dart' as http;
class BizController extends GetxController {
  var authController = Get.put(AuthController());
  var profileController = Get.put(ProfileController());
  var userId = ''.obs;
  var isLoading = false.obs;
  var sponsorIdValidate = false.obs;
  var  nameValidate= false.obs;
  var  mobileValidate= false.obs;
  var  mailValidate= false.obs;
  var  passwordValidate= false.obs;

  var sponsorIdController = TextEditingController().obs;
  var nameController = TextEditingController().obs;
  var mobileController = TextEditingController().obs;
  var mailController = TextEditingController().obs;
  var passwordController = TextEditingController().obs;


  var planAmounts=[500,1000,2000,5000,10000,20000,30000,40000,50000].obs;
  var selectedPlan=500.obs;
  var position="LEFT".obs;

  @override
  void onInit() async {
    super.onInit();
    SharedPreferences.getInstance().then((preferences) {
      userId.value = preferences.getString('userIdShared') ?? '';
    });

  }

  Future<void> activateUser(context,passUserId)async{
    if(passUserId!=''){
      String uri = '${url}action.php';
      var res = await http.post(Uri.parse(uri), body: {
        'user_id': passUserId.toString(),
        'activator_id': userId.value.toString(),
        'activateUser': '',
      });

      var  data = jsonDecode(res.body);

      if(data!['res']=='already_activate'){
        VxToast.show(context, msg: 'This Id Already Activate',bgColor: Colors
            .yellow,textColor: Colors.black);
      }
      if(data!['res']=='insufficient_balance'){
        VxToast.show(context, msg: 'Insufficient Balance',bgColor: Colors
            .yellow,textColor: Colors.black);
      }
      else if(data!['res']=='true'){

        VxToast.show(context, msg: 'Activate Successfully',bgColor: greenColor,
            textColor: whiteColor);

        Navigator.push(context, MaterialPageRoute(builder: (context)=>Home()));
      }
      else{
        VxToast.show(context, msg: 'Something Wrong',bgColor: Colors.red,
            textColor: whiteColor);
      }

    }
  }

  Future<void> registerFromPanel(context,placementId,position)async{
    print("registerFromPanel positisiton is ${position}");
    print("registerFromPanel placementid is ${placementId}");
    nameController.value.text.isEmpty ? nameValidate.value=true : nameValidate.value=false;
    mobileController.value.text.isEmpty ? mobileValidate.value=true : mobileValidate.value=false;

    passwordController.value.text.isEmpty ? passwordValidate.value=true : passwordValidate.value=false;

    if(nameController.value.text.isNotEmpty && mobileController.value.text.isNotEmpty  && passwordController.value.text.isNotEmpty ){

        String uri = '${url}action.php';
        var res = await http.post(Uri.parse(uri), body: {
          'placement_id': placementId.toString(),
          'activator_id': userId.value.toString(),
          'name': nameController.value.text.toString(),
          'mobile': mobileController.value.text.toString(),
          'mail': mailController.value.text.toString(),
          'password': passwordController.value.text.toString(),
          'plan_amount':selectedPlan.value.toString(),
          'position':position.toString(),
          'registerFromPanel': '',
        });
 print("registerFromPanel ${res.body}");
      var  data = jsonDecode(res.body);
        if(data!['res']=='wrong_sponsor'){
          VxToast.show(context, msg: 'Wrong Sponsor Id',bgColor: redColor,textColor: whiteColor);
        }
        else if(data!['res']=='insufficient_balance'){
          VxToast.show(context, msg: 'Insufficient Balance',bgColor: Colors.yellow,textColor: Colors.black);
        }
        else if(data!['res']=='mobile_exist'){
          VxToast.show(context, msg: 'Mobile Number Already Exist',bgColor: Colors.yellow,textColor: Colors.black);
        }
        else if(data!['res']=='true'){
          sponsorIdController.value.text='';
          nameController.value.text='';
          mobileController.value.text='';
          mailController.value.text='';
          passwordController.value.text='';
          VxToast.show(context, msg: 'Register Successfully',bgColor: greenColor,textColor: whiteColor);
           profileController.onInit();
          var teamController=Get.put(TeamController());
          await teamController.getTreeIds(userId.value.toString().toString());
          Navigator.push(context, MaterialPageRoute(builder: (context)=>WelcomeScreen(userId: data!['user_id'].toString(),password: data!['password'].toString(),name: data!['name'].toString() ,sponsorId:data!['sponsor_id'].toString() ,joinDate: data!['jdate'].toString() )));
        }
        else{
          VxToast.show(context, msg: 'Something Wrong',bgColor: Colors.red,textColor: whiteColor);
        }


    }

    else{
      VxToast.show(context, msg: 'Fill All Filed',bgColor: redColor,textColor: whiteColor);

    }

  }
  var leftTeam=0.obs,rightTeam=0.obs,leftBusiness=0.obs,rightBusiness=0.obs,leftCarry=0.obs,rightCarry=0.obs;
  Future<void> getTreeDetails() async{
    String uri = '${url}action.php';
    var res = await http.post(Uri.parse(uri), body: {
      "getTreeDetails": '',
      "user_id": userId.value.toString(),
    });

    var  data = json.decode(res.body);
    leftTeam.value = int.tryParse(data!['1_count'] ?? '0') ?? 0;
    rightTeam.value = int.tryParse(data!['2_count'] ?? '0') ?? 0;
    leftBusiness.value = int.tryParse(data!['1_biz'] ?? '0') ?? 0;
    rightBusiness.value = int.tryParse(data!['2_biz'] ?? '0') ?? 0;
    leftCarry.value = int.tryParse(data!['1_carry'] ?? '0') ?? 0;
    rightCarry.value = int.tryParse(data!['2_carry'] ?? '0') ?? 0;

  }

  Future<void> applyBiz(context) async {
    String uri = '${url}action.php';
    var res = await http
        .post(Uri.parse(uri), body: {
      "applyBiz": '',
      "user_id": userId.toString(),
    });
  var  data = jsonDecode(res.body);
if(data!['res']=='true'){
  profileController.onInit();
  profileController.isBusiness.value='1'.toString();
  VxToast.show(context, msg: 'Apply Successfully',bgColor: greenColor,textColor: whiteColor);
  Navigator.push(context, MaterialPageRoute(builder: (context)=>const Dashboard()));
}
else{
  VxToast.show(context, msg: 'Something Wrong',bgColor: redColor,textColor: whiteColor);
}

  }
}

