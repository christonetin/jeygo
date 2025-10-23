import '../../views/home/home.dart';

import '../../../consts/consts.dart';
import '../widgets.dart';

class ComingSoon extends StatelessWidget {
  const ComingSoon({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: whiteColor,
      appBar: appBarBack(context,'Coming Soon'),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(comingSoon,width: 200,),
            20.heightBox,
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Home()));
            }, child: "Go Back".text.make()),
          ],),
      ),
    );
  }
}
