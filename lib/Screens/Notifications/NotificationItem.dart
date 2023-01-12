// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import '../../Resource/colors.dart';
import '../../Utils/GeneralDateFormat.dart';

class NotificationItem extends StatelessWidget {
  NotificationItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(top: 10),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          // borderRadius: BorderRadius.circular(10),
          elevation: 2,
          child: Container(
              padding: EdgeInsets.all(15),
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'You have an order scheduled on 20 Jun 2022, 10 AM for 10 Liter Petrol and 10 Liter Diesel at Unnamed road, Mogadishu, Somalia',
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                        fontSize: 14.0),
                  ),
                  Container(
                    width: double.infinity,
                    alignment: Alignment.bottomRight,
                    child: Text(
                      '10:00 AM',
                      style: TextStyle(
                          fontFamily: "Poppins-Regular",
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          fontSize: 14.0),
                    ),
                  )
                ],
              )),
        ));
  }
}
