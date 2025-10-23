import 'package:flutter/material.dart';
import 'package:jeyg/controller/profile_controller.dart';
import '../../../consts/consts.dart';
import '../../../controller/team_controller.dart';
import '../../widgets.dart';
import '../register_from_tree.dart';

class Tree extends StatefulWidget {
  final String passUserid;
  const Tree({super.key,required this.passUserid});

  @override
  State<Tree> createState() => _TreeState();
}

class _TreeState extends State<Tree> {
  var teamController=Get.put(TeamController());
  void initState() {
    super.initState();
    teamController.getTreeIds(widget.passUserid); // load data for this user
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: whiteColor,
      drawer: drawerCardMember(context),
      appBar: appBarBack(context, "Tree"),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Obx(()=> Column(
              children: [
                // root
                50.heightBox,
                buildNode(widget.passUserid.toString()),
                const SizedBox(height: 20),
                // level 2
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    teamController.left.value==''?registerButton(context,widget.passUserid.toString(),"1"): buildNode(teamController.left.value.toString()).onTap((){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> Tree(passUserid: teamController.left.value.toString())));
                    }),
                    const SizedBox(width: 40),
                    teamController.right.value==''?registerButton(context,widget.passUserid.toString(),"2"): buildNode(teamController.right.value.toString()).onTap((){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> Tree(passUserid: teamController.right.value.toString())));
                    }),
                  ],
                ),
                const SizedBox(height: 20),
                // level 3 (4 nodes)

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    teamController.left.value!=''?teamController.leftOne.value!=''? buildNode(teamController.leftOne.value.toString()).onTap((){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> Tree(passUserid: teamController.leftOne.value.toString())));
                    }):registerButton(context, teamController.left.value.toString(),"1"):emptyTree(),

                    const SizedBox(width: 20),

                    teamController.left.value!=''? teamController.leftTwo.value!=''? buildNode(teamController.leftTwo.value.toString()).onTap((){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> Tree(passUserid: teamController.leftTwo.value.toString())));
                    }):registerButton(context, teamController.left.value.toString(),"2"):emptyTree(),
                    const SizedBox(width: 20),

                    teamController.right.value!=''? teamController.rightOne.value!=''? buildNode(teamController.rightOne.value.toString()).onTap((){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> Tree(passUserid: teamController.rightOne.value.toString())));
                    }):registerButton(context, teamController.right.value.toString(),"1"):emptyTree(),
                    const SizedBox(width: 20),
                    teamController.right.value!=''? teamController.rightTwo.value!=''? buildNode(teamController.rightTwo.value.toString()).onTap((){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> Tree(passUserid: teamController.rightTwo.value.toString())));
                    }):registerButton(context, teamController.right.value.toString(),"2"):emptyTree(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget emptyTree(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Center(
        child: Text("Waiting",style: TextStyle(color: Colors.white),),
      ),
    );
  }

  Widget buildNode(String title) {
    var profileController = Get.put(ProfileController());

    // Load data when widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!profileController.userNames.containsKey(title)) {
        profileController.loadUserName(title);
      }
    });

    return Obx(() => Center(
      child: Column(  mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Text(
            profileController.isLoadingId(title)
                ? "$title\nLoading..."
                : "$title\n${profileController.userNames[title] ?? 'Not found'}",
            style: const TextStyle(fontSize: 16, color: Colors.white,),
          ),
        ],
      ).box.shadowSm.color(Colors.green).padding(const EdgeInsets.all(5)).make(),
    ));
  }

  Widget registerButton(context,String placementId,String position) {
    return ElevatedButton(onPressed: (){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterFromTree(placementId: placementId,position: position)));
    }, child: "New".text.center.make());
  }
}


class LinePainter extends CustomPainter {
  final Offset start;
  final Offset end;

  LinePainter(this.start, this.end);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2;

    canvas.drawLine(start, end, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

