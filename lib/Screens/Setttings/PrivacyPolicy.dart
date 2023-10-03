import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Resource/colors.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  final String htmlData = """
     <!DOCTYPE html>
<html>
<body>
    <h2>Personal Information Collected:</h2>
    <p>A description of the types of personal information the app collects, such as names, contact information, or any other relevant data.</p>

    <h2>How Information is Used:</h2>
    <p>An explanation of how the collected information will be used. For example, the app may use the data to create and manage customer profiles, process sales orders, or for analytics purposes.</p>
    
    <h2>Security Measures:</h2>
    <p>Information about the security measures in place to protect the collected data. This might include encryption methods, access controls, and other security practices.</p>
    
    <h2>User Controls:</h2>
    <p>Information on how users can control their data, including options for opting out of certain data collection or deleting their accounts.</p>
    
    <h2>Policy Updates:</h2>
    <p>A statement indicating that the privacy policy may be updated from time to time, and how users will be notified of such changes.</p>
    
    <h2>Compliance:</h2>
    <p>Confirmation that the app complies with relevant data protection laws and regulations.</p>
    
    <p>Remember, it's crucial to read the privacy policy carefully to understand how your data is being handled. If you have specific concerns or questions, you may also consider reaching out to the app's support or customer service for clarification.</p>
</body>
</html>
 """;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: false,
          backgroundColor: colorPrimary,
          leading: InkWell(
              onTap: () {
                Get.back();
              },
              child: const Icon(Icons.arrow_back_ios)),
          title: const Text(
            "Privacy Policy",
            style: TextStyle(
                fontFamily: "QuickSand-bold",
                fontWeight: FontWeight.w400,
                fontSize: 18),
          ),
        ),
        body: SingleChildScrollView(
            child: Html(
          data: htmlData,
          style: {
            "body": Style(
              fontFamily: "Quicksand-Regular",
              fontSize: FontSize(14),
              color: Colors.black,
              textAlign: TextAlign.start,
            ),
          },
        )));
  }
}
