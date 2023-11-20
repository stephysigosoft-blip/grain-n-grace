import 'package:flutter/material.dart';

import 'package:grain_n_grace/Model/ChefPerformance.dart';
import 'package:grain_n_grace/Resource/Strings.dart';

class ChefTile extends StatelessWidget {
  final ChefData data;
  const ChefTile({
    Key? key,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(horizontal: 15),
        width: MediaQuery.of(context).size.width,
        height: 110,
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(10)),
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                      child: RichText(
                          text: TextSpan(
                              text: "Total Demo Scheduled",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              children: [
                        TextSpan(
                            text: "             :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    data.totalDemoScheduled,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Poppins-Regular',
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                      child: RichText(
                          text: TextSpan(
                              text: "total Demo Done",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              children: [
                        TextSpan(
                            text: "                        :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    data.totalDemoDone,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Poppins-Regular',
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                      child: RichText(
                          text: TextSpan(
                              text: Strings.feedback,
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              children: [
                        TextSpan(
                            text: "                                     :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 21,
                  ),
                  Text(
                    data.feedback!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Poppins-Regular',
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                      child: RichText(
                          text: TextSpan(
                              text: "percentage of Achievement",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.grey[600]),
                              // ignore: prefer_const_literals_to_create_immutables
                              children: [
                        TextSpan(
                            text: "   :",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold))
                      ]))),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    data.percentageOfAchievement!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Poppins-Regular',
                    ),
                  )
                ],
              ),
            ],
          ),
        ));
  }
}
