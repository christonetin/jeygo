import 'package:intl/intl.dart';
import '../../controller/message_controller.dart';
import '../../../consts/consts.dart';

import '../widgets.dart';



class ReceiveMessage extends StatelessWidget {
  const ReceiveMessage({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(MessageController());
    return Scaffold(
      backgroundColor: whiteColor,
      drawer: drawerCardMember(context),
      appBar: appBarBack(context, 'Inbox'),
      body: Center(
        child: Obx(()=> Column(
          children: [

            Expanded(
                child:  FutureBuilder<List<Map<String, dynamic>>>(
                  future:controller.receiveMessages(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      List<Map<String, dynamic>> dataList = snapshot.data!;
                      return ListView.builder(
                        itemCount: dataList.length,
                        itemBuilder: (context, index) {
                          Map<String, dynamic> data = dataList[index];
                          return Container(
                            margin:const EdgeInsets.all(5.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.0),
                              color: Vx.amber100,
                            ),
                            child: ListTile(

                              title: Text(data['subject']),
                              subtitle: Text(data['message']), // assume 'subtitle' is a key in the data map
                              trailing: Text(strTime(data['jdate'], 1)), // assume 'trailing' is a key in the  map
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


