
import '../../../consts/consts.dart';

import '../../../controller/team_controller.dart';
import '../../widgets.dart';


class ReferralTeam extends StatelessWidget {
  const ReferralTeam({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(TeamController());
    return Scaffold(
      backgroundColor: whiteColor,
      drawer: drawerCardMember(context),
      appBar: appBarBack(context, "Referral Team"),
      body: Center(
        child: Obx(()=> Column(
          children: [

            Expanded(
                child:  FutureBuilder<List<Map<String, dynamic>>>(
                  future:controller.referralTeam(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      List<Map<String, dynamic>> dataList = snapshot.data!;
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columns: const [
                            DataColumn(label: Text('User ID')),
                            DataColumn(label: Text('Name')),
                            DataColumn(label: Text('Mobile')),
                            DataColumn(label: Text('Join Date')),
                            DataColumn(label: Text('Status')),
                          ],
                          rows: dataList.map((data) {
                            return DataRow(cells: [
                              DataCell(Text(data['user_id'] ?? '')),
                              DataCell(Text(data['name'] ?? '')),
                              DataCell(Text(data['mobile'] ?? '')),
                              DataCell(Text(strTime(data['jdate'], 1).toString())),
                              DataCell(Text(
                                data['status'] == "1" ? 'Active' : 'Inactive',
                                style: TextStyle(
                                  color: data['status'] == 1 ? Vx.green600 : Vx.red600,
                                ),
                              )),
                            ]);
                          }).toList(),
                        ),
                      )
                      ;
                    } else if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    } else {
                      return Center(child: loadingIndicator());
                    }
                  },
                )


            ),

          ],
        ),
        ),
      ),
    );
  }
}


