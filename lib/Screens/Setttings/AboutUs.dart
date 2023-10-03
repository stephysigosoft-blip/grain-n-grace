import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Resource/colors.dart';



class AboutUs extends StatelessWidget {
  AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    final String htmlData = """
      <!DOCTYPE html>
      <html>
      <body>
          <p>At Salesspark, we understand the importance of seamless and efficient business operations. Our app is designed to empower your team by simplifying the process of adding customers and creating sales orders. We believe in providing a user-friendly platform that streamlines your workflow, saving you time and enhancing productivity.</p>

          <h2>Our Mission</h2>
          <p>Our mission is to revolutionize the way businesses handle customer data and sales processes. We are committed to delivering an intuitive and feature-rich app that meets the unique needs of your organization.</p>

          <h2>Key Features</h2>
          <ul>
              <li>Effortless Customer Management: Easily add and manage customer information in one central location.</li>
              <li>Streamlined Sales Orders: Create sales orders with a few simple steps, reducing complexity and minimizing errors.</li>
              <li>User-Friendly Interface: Our app is designed with you in mind, ensuring a smooth and intuitive user experience.</li>
              <li>Secure and Reliable: We prioritize the security of your data. Our robust security measures protect your information.</li>
          </ul>

          <h2>Who We Are</h2>
          <p>Salesspark is the result of the collaborative efforts of a dedicated team of developers, designers, and business professionals. We bring a wealth of experience in both technology and business processes to create a solution that addresses the real-world challenges faced by your team.</p>

          <h2>Connect With Us</h2>
          <p>We value your feedback and input. If you have any questions, suggestions, or just want to say hello, feel free to reach out to us at contact@example.com Contact Email</a>. Your insights are crucial in helping us continually improve and refine Salesspark.</p>

          <p>Thank you for choosing Salesspark to enhance your business processes. We look forward to being a trusted partner in your journey towards increased efficiency and success.</p>
      </body>
      </html>
    """;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(Icons.arrow_back_ios),
          ),
        ),
        leadingWidth: 40,
        backgroundColor: colorPrimary,
        title: const Text(
          "About Grainngrace",
          style: TextStyle(
              color: Colors.white,
              fontFamily: "Quicksand-SemiBold",
              fontSize: 18),
        ),
        centerTitle: false,
      ),
      body:  SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          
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
          ]),
        ),
      );
    
  }
}
