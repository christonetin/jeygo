
import '../../../consts/consts.dart';
import '../../../controller/history_controller.dart';
import '../../widgets.dart';


class IncomeMonthly extends StatelessWidget {
  const IncomeMonthly({super.key});

  @override
  Widget build(BuildContext context) {
    var historyController = Get.put(HistoryController());
    return Scaffold(
      backgroundColor: whiteColor,
      drawer: drawerCardMember(context),
      appBar:appBarBack(context, 'Monthly Incentive'),
      body: Center(
        child: Obx(()=> Column(
          children: [

            Expanded(
                child:  FutureBuilder<List<Map<String, dynamic>>>(
                  future:historyController.getIncomeReport('weekly_income'),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      List<Map<String, dynamic>> dataList = snapshot.data!;
                      return ListView.builder(
                        itemCount: dataList.length,
                        itemBuilder: (context, index) {
                          Map<String, dynamic> data = dataList[index];
                          return Card(
                            child: ListTile(
                              leading: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [

                                  Text(strTime(data['jdate'].toString(), 1)),

                                ],
                              ),

                              title: Text(data['comment']), // assume 'subtitle' is a key in the data map
                              trailing: Text(data['credit'],style: TextStyle(color: greenColor,fontSize: 15),), // assume 'trailing' is a key in the dRata map
                            ),
                          );
                        },
                      );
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


