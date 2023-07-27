import 'package:flutter/material.dart';

class NoDataWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.only(left: 15, right: 15, top: 100),
        child: SafeArea(
            child: Stack(
          children: <Widget>[
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(
                      bottom: 50,
                      // top: 100,
                      left: 40,
                      right: 40),
                  child: Image.asset(
                    "lib/Assets/Images/nodata.png",
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  child: Column(
                    children: [
                      Text(
                        "No Result Found",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins-Regular',
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Text(
                        "There is no result to show",
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.normal),
                      ),
                      SizedBox(
                        height: 3,
                      ),
                      Text(
                        "you right now.",
                        style: TextStyle(
                            fontFamily: 'Poppins-Regular',
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.normal),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        )));
  }
}
