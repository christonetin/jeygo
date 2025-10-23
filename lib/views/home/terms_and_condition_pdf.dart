
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../consts/consts.dart';
import '../widgets.dart';

class TermsAndConditionPdf extends StatelessWidget {
  const TermsAndConditionPdf({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: appBarBack(context, "Terms and condition"),
      body:  SfPdfViewer.asset(
        termsConditionPdf,
      ),
    );
  }
}
