import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

import '../../../Resource/Strings.dart';

class SalesOderItems extends StatelessWidget {
  const SalesOderItems({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: (() {}),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.newPrimarySalesOrder,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {}),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.newsecondarysalesorder,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {}),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.viewprimarysalesorder,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {}),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.view_secondary_sale,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {}),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.dailyConsolidation,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {}),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.addnewstockreturn,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {}),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.viewStockReturn,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {}),
          child: Row(
            children: [
              Container(
                  margin: EdgeInsets.only(left: 55),
                  child: Text(
                    Strings.liveStock,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
      ],
    );
  }
}
