import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:sizer/sizer.dart';



class TermsandConditions extends StatelessWidget {
  TermsandConditions({super.key});

  @override
  Widget build(BuildContext context) {
    final String htmlData = """
    <!DOCTYPE html>
<html>
<body>
    <h2>Acceptance of Terms:</h2>
    <p>By accessing and using Salesspark, you agree to abide by these terms and conditions. If you do not agree with any part of these terms, please do not use the app.</p>
    
    <h2>Use of the App:</h2>
    <p>Salesspark is designed to assist employees in adding customers and creating sales orders. Your use of the app is subject to compliance with these terms and any applicable laws.</p>
    
    <h2>User Accounts:</h2>
    <p>To access certain features of the app, you may need to create a user account. You are responsible for maintaining the confidentiality of your account information.</p>
    
    <h2>Data and Privacy:</h2>
    <p>We collect and process personal information in accordance with our privacy policy. By using the app, you consent to such collection and processing.</p>
    
    <h2>Responsibilities:</h2>
    <p>You agree to use the app responsibly and not engage in any activities that may harm the app, other users, or violate any laws.</p>
    
    <h2>Intellectual Property:</h2>
    <p>The app and its content are protected by intellectual property laws. You agree not to reproduce, modify, or distribute any part of the app without our written consent.</p>
    
    <h2>Limitation of Liability:</h2>
    <p>We are not liable for any direct, indirect, incidental, special, or consequential damages arising out of or in any way connected with the use of the app.</p>
    
    <h2>Termination:</h2>
    <p>We reserve the right to terminate or suspend your access to the app at any time, with or without cause.</p>
    
    <h2>Changes to Terms:</h2>
    <p>We may update these terms from time to time. It is your responsibility to review these terms periodically for changes.</p>
    
    <h2>Contact Information:</h2>
    <p>For questions or concerns regarding these terms, please contact us at info@grainngrace.co </a></p>
</body>
</html>
    """;
    return Sizer(builder: (context, orientation, deviceType) {
      return Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: false,
          backgroundColor: colorPrimary,
          leading: IconButton(
            onPressed: (() {
              Get.back();
            }),
            icon: const Icon(Icons.arrow_back_ios_new),
          ),
          title: const Text(
            'Terms & Conditions',
            style: TextStyle(fontFamily: 'Quicksand-SemiBold', fontSize: 18),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 10,
              ),
              Html(
                data: htmlData,
                style: {
                  "body": Style(
                    fontFamily: "Quicksand-Regular",
                    fontSize: FontSize(14),
                    color: Colors.black,
                    textAlign: TextAlign.start,
                  ),
                },
              ),
              const SizedBox(
                height: 40,
              ),
            ],
          ),
        ),
      );
    });
  }
}
