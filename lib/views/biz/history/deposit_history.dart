
import 'package:photo_view/photo_view.dart';
import '../../../consts/consts.dart';
import '../../../controller/history_controller.dart';
import '../../widgets.dart';

class DepositHistory extends StatelessWidget {
  const DepositHistory({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(HistoryController());
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: appBarBack(context, "WALLET HISTORY"),
      body: Center(
        child: Obx(()=> Column(
          children: [

            Expanded(
                child:  FutureBuilder<List<Map<String, dynamic>>>(
                  future:controller.depositHistory(),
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
                              color: const Color.fromARGB(255, 160, 206, 245),
                            ),
                            child: ListTile(
                              leading: Container(

                                width: 50,
                                height: 50,
                                child: PhotoView(
                                  imageProvider: NetworkImage('$imgUrl/payment_proof/${data['pic']}'),
                                  minScale: PhotoViewComputedScale.contained,
                                  maxScale: PhotoViewComputedScale.covered * 5,
                                ),
                              ),
                              title:  Text("Rs: ${data['amount']} / Ref No : ${data['ref_id']}"),
                              subtitle: Text(strTime(data['jdate'].toString(), 1).toString()),
                              trailing: data['status']=="1"?const Text('Complete',style: TextStyle(color: Vx.green600),):const Text('Pending',style: TextStyle(color: Vx.red600),), // assume 'trailing' is a key in the dRata map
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


