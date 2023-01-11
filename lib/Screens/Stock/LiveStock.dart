import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Resource/Strings.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';

import '../Notifications/NotificationsListing.dart';
import '../PrimaryCustomer/ExpansionTileCustom.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';

class LiveStock extends StatefulWidget {
  const LiveStock({Key? key}) : super(key: key);

  @override
  State<LiveStock> createState() => _LiveStockState();
}

class _LiveStockState extends State<LiveStock> {
  List<Person> persons = [];
  bool visible = true;

  @override
  void initState() {
    super.initState();

    persons.add(Person(
        id: "1",
        name: "Hari Prasad Chaudhary",
        phone: "9812122233",
        address: "Kathmandu, Nepal"));
    persons.add(Person(
        id: "2",
        name: "Krishna Karki",
        phone: "9812122244",
        address: "Pokhara, Nepal"));
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return Scaffold(
          backgroundColor: bgGray,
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
            title: Text(
              Strings.liveStock,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Poppins-Regular',
                  fontWeight: FontWeight.bold),
            ),
            actions: [
              InkWell(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => NotificationsListing(),
                  ));
                },
                child: Container(
                  margin: EdgeInsets.only(right: 15),
                  child: Image.asset(
                    'lib/Assets/Images/bell.png',
                    width: 25,
                    height: 25,
                  ),
                ),
              )
            ],
          ),
          body: Container(
            color: bgGray,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: double.infinity,
                  height: 65,
                  margin: EdgeInsets.only(top: 2.h, left: 15, right: 15),
                  padding: EdgeInsets.only(
                    left: 15,
                    right: 15,
                  ),
                  // margin: EdgeInsets.only(bottom:
                  // 10),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(80)),
                      border: Border.all(color: Colors.grey.shade300)),
                  child: DropdownSearch<String>(
                    popupProps: PopupProps.menu(
                      showSelectedItems: true,
                      showSearchBox: true,
                      textStyle: TextStyle(
                          color: colorPrimary.withOpacity(0.5),
                          fontSize: 12,
                          fontFamily: 'Poppins-Regular',
                          fontWeight: FontWeight.bold),
                    ),
                    items: ["Item A", "Item B", "Item C", 'Item D'],
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      dropdownSearchDecoration: InputDecoration(
                        border: InputBorder.none,
                        label: Text(
                          Strings.itemname_code,
                          style: TextStyle(
                              color: colorPrimary.withOpacity(0.5),
                              fontSize: 12,
                              fontFamily: 'Poppins-Regular',
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    dropdownButtonProps: DropdownButtonProps(
                      icon: Image.asset(
                        'lib/Assets/Images/upanddownarrow.png',
                        height: 14,
                        width: 14,
                        color: Colors.grey.shade900,
                      ),
                    ),
                    onChanged: print,
                    selectedItem: "Distributor A",
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(15),
                  child: Card(
                    elevation: 2,
                    shadowColor: Colors.black,
                    color: Colors.white,
                    child: SizedBox(
                      width: double.infinity,
                      height: 150,
                      child: Padding(
                        padding: const EdgeInsets.only(
                            top: 10.0, bottom: 10, left: 20, right: 10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              "Item Name A",
                              style: TextStyle(
                                  color: colorPrimary,
                                  fontSize: 20,
                                  fontFamily: 'Poppins-Regular',
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Text(
                              Strings.balance_stock,
                              style: TextStyle(
                                  color: colorPrimary.withOpacity(0.5),
                                  fontSize: 12,
                                  fontFamily: 'Poppins-Regular',
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "500 Kg",
                              style: TextStyle(
                                  color: colorPrimary,
                                  fontSize: 20,
                                  fontFamily: 'Poppins-Regular',
                                  fontWeight: FontWeight.normal),
                            ),
                          ],
                        ), //Column
                      ), //Padding
                    ), //SizedBox
                  ), //Card
                )
              ],
            ),
          ));
    });
  }
}
