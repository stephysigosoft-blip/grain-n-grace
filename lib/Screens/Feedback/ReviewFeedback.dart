import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../../Utils/InternetAvailability.dart';

import '../Notifications/NotificationsListing.dart';
import '../Widgets/GradientButton.dart';
class ReviewFeedback extends StatefulWidget {
  const ReviewFeedback({Key? key}) : super(key: key);
  static String routeName = "/profile";


  @override
  State<ReviewFeedback> createState() => _ReviewFeedbackState();
}

class _ReviewFeedbackState extends State<ReviewFeedback> {

  @override
  void initState() {
    super.initState();
    InternetAvailability().then((intenet) {
      if (intenet != null && intenet) {
        // getMyProfile();
      } else {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(builder: (context) => NoInternetConnection()),
        // );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const double verticalGap = 20;
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorPrimary,
        titleSpacing: 0,
        elevation: 1,
        centerTitle: false,
        leading: InkWell(
          onTap: () {
            Navigator.of(context).pop(true);
          },
          child: const Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
        ),
        title:  Text(Strings.review_feeback,
          style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontFamily: 'Poppins-Regular',
              fontWeight: FontWeight.bold
          ),),

        actions: [
          InkWell(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => NotificationsListing(),
              ));
            },
            child:
            Container(
              margin: EdgeInsets.only(right: 15),
              child: Image.asset('lib/Assets/Images/bell.png',width: 25,height: 25,),
            ),)


        ],
      ),
      backgroundColor:Colors.white,
      body:
      // _isLoading
      //     ?  Container(
      //     color: Colors.white,
      //     child:Center(
      //       child: CircularProgressIndicator(
      //         color: colorPrimary,
      //       ),
      //     ))
      //     :
      SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Container(
          padding: const EdgeInsets.all(10),
          color: Colors.white,
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(
                      height: verticalGap,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        Strings.name_of_associate,
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 13,
                            color: Colors.grey.shade900,
                            fontWeight: FontWeight.normal),
                      ),),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        "Associate Name",
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),),
                    const SizedBox(
                      height: verticalGap,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        Strings.sample_arranged_month,
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 13,
                            color: Colors.grey.shade900,
                            fontWeight: FontWeight.normal),
                      ),),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        "July",
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),),
                    const SizedBox(
                      height: verticalGap,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        Strings.sample_name,
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 13,
                            color: Colors.grey.shade900,
                            fontWeight: FontWeight.normal),
                      ),),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        "Sample AB",
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),),

                    const SizedBox(
                      height: verticalGap,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        Strings.arranged_on,
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 13,
                            color: Colors.grey.shade900,
                            fontWeight: FontWeight.normal),
                      ),),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        "01 July 2022, 10:00AM",
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),),
                    const SizedBox(
                      height: verticalGap,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        Strings.sample_send_on,
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 13,
                            color: Colors.grey.shade900,
                            fontWeight: FontWeight.normal),
                      ),),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        "01 July 2022, 10:00AM",
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),),
                    const SizedBox(
                      height: verticalGap,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        Strings.test_feedback,
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 13,
                            color: Colors.grey.shade900,
                            fontWeight: FontWeight.normal),
                      ),),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        "Sed ut perspiciatis unde omnis",
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),),
                    const SizedBox(
                      height: verticalGap,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        Strings.reason,
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 13,
                            color: Colors.grey.shade900,
                            fontWeight: FontWeight.normal),
                      ),),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        "Sed ut perspiciatis unde omnis",
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),),
                    const SizedBox(
                      height: verticalGap,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        Strings.expect_order,
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 13,
                            color: Colors.grey.shade900,
                            fontWeight: FontWeight.normal),
                      ),),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        "20 July 2022",
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),),
                    const SizedBox(
                      height: verticalGap,
                    ),

                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        Strings.remarks,
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 13,
                            color: Colors.grey.shade900,
                            fontWeight: FontWeight.normal),
                      ),),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      padding: const EdgeInsets.only(left: 15),
                      child:
                      Text(
                        "Ponec finibus Sed ut perspiciatis unde omnis",
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),),
                  ],
                ),

                SizedBox(height: 50,),
                Container(
                  margin: EdgeInsets.all(15),
                  child:
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child:
                        Container(
                          height: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: colorPrimary,
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(color: colorPrimary)
                          ),
                          child: TextButton(
                              child: Text(
                                  Strings.cancel,
                                  style: TextStyle(fontSize: 14,
                                      color: colorPrimary,
                                      fontFamily: 'Poppins-Regular',
                                      fontWeight: FontWeight.normal
                                  )
                              ),
                              style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all<Color>(Colors.white),
                                  // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                                  foregroundColor: MaterialStateProperty.all<Color>(colorPrimary),
                                  fixedSize: MaterialStateProperty.all(const Size(200, 40)),
                                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(50.0),
                                        // side: BorderSide(color: colorPrimary),
                                      )
                                  )
                              ),
                              onPressed: () => {
                                Navigator.pop(context)
                              }
                          ),
                        ),
                      ),

                      SizedBox(width: 15,),

                      Expanded(child:
                      GradientButton(
                          onPressed: () {
                            // Navigator.push(
                            //     context, MaterialPageRoute(builder: (context) => TrackDelivery()));
                          },
                          height: 40,
                          borderRadius: BorderRadius.circular(20),
                          child: Text(Strings.submit,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontFamily: 'Poppins-Regular',
                                  fontWeight: FontWeight.normal))
                      ))
                    ],
                  ),),

          ]),
        ),),

    );
  }
}
