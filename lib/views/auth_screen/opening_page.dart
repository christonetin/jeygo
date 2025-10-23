

import 'package:jeyg/views/auth_screen/login_screen.dart';
import 'package:video_player/video_player.dart';
import '../../consts/consts.dart';

class OpeningPage extends StatefulWidget {
  const OpeningPage({super.key});

  @override
  State<OpeningPage> createState() => _OpeningPageState();
}

class _OpeningPageState extends State<OpeningPage> {

  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset("assets/jeyo.mp4") // 📂 from assets
    // you can also use .network("https://...") for online videos
      ..setLooping(true) // ✅ makes video loop
      ..initialize().then((_) {
        setState(() {}); // refresh UI when video is ready
        _controller.play(); // auto play
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

   return Scaffold(
     backgroundColor: Colors.black,
     body: SafeArea(

       child: Padding(
         padding: const EdgeInsets.all(8.0),
         child: SingleChildScrollView(
           child: Column(children: [
             Image.asset('assets/openingPage.jpg'),
             20.heightBox,
             ElevatedButton(onPressed: (){
               Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
             }, child: "Login Page".text.make()),
             10.heightBox,
             _controller.value.isInitialized
                 ? AspectRatio(
               aspectRatio: _controller.value.aspectRatio,
               child: VideoPlayer(_controller),
             )
                 : const CircularProgressIndicator(),
           ],),
         ),
       ),
     ),
   );
  }
}
