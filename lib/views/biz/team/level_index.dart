import '../../../consts/consts.dart';
import '../../../controller/team_controller.dart';
import '../../widgets.dart';

class LevelIndex extends StatelessWidget {
  const LevelIndex({super.key});
  @override
  Widget build(BuildContext context) {
    var controller = Get.put(TeamController());
    controller.levelTable();
    return Scaffold(
      backgroundColor: whiteColor,
      drawer: drawerCardMember(context),
      appBar: appBarBack(context, "Level Team"),
      body: Center(
        child: Obx(()=> Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Table(
                  border: TableBorder.all(),
                  children: [
                    const  TableRow(
                      children: [
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text('Level', style: TextStyle(fontWeight: FontWeight.bold)))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text('Team', style: TextStyle(fontWeight: FontWeight.bold)))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text('Income', style: TextStyle(fontWeight: FontWeight.bold)))),
                      ],
                    ),

                    TableRow(
                      children: [
                        const TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("1"))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child:Row(children: [
                          "${controller.level_1.value.toString()} ".text.make(),
                        ],))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text(controller.level_1income.value.toString()))),

                      ],
                    ),
                    TableRow(
                      children: [
                        const TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("2"))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child:Row(children: [
                          "${controller.level_2.value.toString()} ".text.make(),
                        ],))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text(controller.level_2income.value.toString()))),

                      ],
                    ),
                    TableRow(
                      children: [
                        const TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("3"))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child:Row(children: [
                          "${controller.level_3.value.toString()} ".text.make(),
                        ],))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text(controller.level_3income.value.toString()))),

                      ],
                    ),
                    TableRow(
                      children: [
                        const TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("4"))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child:Row(children: [
                          "${controller.level_4.value.toString()} ".text.make(),
                        ],))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text(controller.level_4income.value.toString()))),

                      ],
                    ),
                    TableRow(
                      children: [
                        const TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("5"))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child:Row(children: [
                          "${controller.level_5.value.toString()} ".text.make(),
                        ],))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text(controller.level_5income.value.toString()))),

                      ],
                    ),
                    TableRow(
                      children: [
                        const TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("6"))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child:Row(children: [
                          "${controller.level_6.value.toString()} ".text.make(),
                        ],))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text(controller.level_6income.value.toString()))),

                      ],
                    ),
                    TableRow(
                      children: [
                        const TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("7"))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child:Row(children: [
                          "${controller.level_7.value.toString()} ".text.make(),
                        ],))),
                        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text(controller.level_7income.value.toString()))),

                      ],
                    ),




                  ],
                ),
              ),
            ),

          ],
        ),
        ),
      ),
    );
  }
}


