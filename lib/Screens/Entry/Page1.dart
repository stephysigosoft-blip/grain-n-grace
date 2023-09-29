import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/PaymentController.dart';
import 'package:grain_n_grace/Model/EntryModel.dart';
import 'package:grain_n_grace/Screens/Customer/CustomerDetails.dart';
import 'package:grain_n_grace/Screens/Entry/TabbarController.dart';

import '../../Resource/Strings.dart';
import 'CustomEntryList.dart';

class Page1 extends StatefulWidget {
  const Page1({Key? key}) : super(key: key);

  @override
  State<Page1> createState() => PageState();


}

class PageState extends State<Page1> {
  ScrollController scrollController = ScrollController();
  EntryTabController entryTabController = EntryTabController();


  @override
  void dispose() {
    scrollController.removeListener(scrollControllerAction);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    scrollController.addListener(scrollControllerAction);
    super.initState();
  }

  scrollControllerAction() async {
    if (scrollController.position.maxScrollExtent ==
        scrollController.position.pixels) {
      // limit = 10;
      Get.find<PaymentController>().itemCount =
          Get.find<PaymentController>().itemCount + 10;
      Get.find<PaymentController>().startCount =
          Get.find<PaymentController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    String entry = "";
    if(entryTabController.controller.index == 0) {
      entry = "1";
    }
    else if(entryTabController.controller.index == 1) {
    entry = "3";
    }
    else if(entryTabController.controller.index == 2) {
     entry = "12";
    }
    try {
      Get.find<PaymentController>().loadMore(true);
      List<Message> data = await Get.find<PaymentController>()
          .getEntry("");
      List<Message> neworderList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          neworderList = data;
        }
        Get.find<PaymentController>()
            .message
            .addAll(neworderList);
        Get.find<PaymentController>().update();
      }

      Get.find<PaymentController>().loadMore(false);
    } catch (error) {
      print(error.toString());
    }
  }



  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller:  scrollController,
        child: GetBuilder<PaymentController>(
          init: PaymentController(),
          builder: (paymentController) {
            return paymentController.message.length == 0 ?
            Center(
                child: Container(
                  margin: EdgeInsets.only(top: 200),
                  child: Text(
                    "No Payment Logs",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black
                    ),
                  ),
                )
            ) :
            Container(
              child: ListView.builder(
                itemCount: paymentController.message.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return
                    EntryExpantionTile(
                         trailing: SizedBox.shrink(),
                         title:
                         InkWell(
                             onTap: () {
                               Get.to(CustomerDetails());
                             },
                             child: Container(
                             child: Column(
                               // crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 SizedBox(
                                   height: 10,
                                 ),
                                 Container(
                                   padding: EdgeInsets.only(
                                       left: 10, right: 10, bottom: 0),
                                   child: Row(
                                     mainAxisAlignment: MainAxisAlignment
                                         .spaceBetween,
                                     crossAxisAlignment: CrossAxisAlignment
                                         .start,
                                     children: [
                                       Expanded(
                                         flex: 4,
                                         child: Text(Strings.customerName,
                                             style: TextStyle(
                                                 color: Colors.grey.shade600,
                                                 fontSize: 13,
                                                 fontWeight: FontWeight.normal,
                                                 fontFamily: "Poppins-Regular")),
                                       ),
                                       Text(" : ",
                                           style: TextStyle(
                                               color: Colors.black,
                                               fontSize: 13,
                                               fontWeight: FontWeight.normal,
                                               fontFamily: "Poppins-Regular")),
                                       SizedBox(
                                         width: 5,
                                       ),
                                       Expanded(
                                         flex: 3,
                                         child: Text(
                                             paymentController.message[index]
                                                 .customerName,
                                             textAlign: TextAlign.start,
                                             style: TextStyle(
                                                 color: Colors.black,
                                                 fontSize: 13,
                                                 fontWeight: FontWeight.bold,
                                                 fontFamily: "Poppins-Regular")),
                                       ),
                                     ],
                                   ),
                                 ),
                                 SizedBox(
                                   height: 10,
                                 ),
                                 Container(
                                   padding: EdgeInsets.only(
                                       left: 10, right: 10, bottom: 0),
                                   child: Row(
                                     mainAxisAlignment: MainAxisAlignment
                                         .spaceBetween,
                                     crossAxisAlignment: CrossAxisAlignment
                                         .start,
                                     children: [
                                       Expanded(
                                         flex: 4,
                                         child: Text(Strings.customerGroup,
                                             style: TextStyle(
                                                 color: Colors.grey.shade600,
                                                 fontSize: 13,
                                                 fontWeight: FontWeight.normal,
                                                 fontFamily: "Poppins-Regular")),
                                       ),
                                       Text(" : ",
                                           style: TextStyle(
                                               color: Colors.black,
                                               fontSize: 13,
                                               fontWeight: FontWeight.normal,
                                               fontFamily: "Poppins-Regular")),
                                       SizedBox(
                                         width: 5,
                                       ),
                                       Expanded(
                                         flex: 3,
                                         child: Text(
                                             paymentController.message[index]
                                                 .customerGroup!,
                                             textAlign: TextAlign.start,
                                             style: TextStyle(
                                                 color: Colors.black,
                                                 fontSize: 13,
                                                 fontWeight: FontWeight.bold,
                                                 fontFamily: "Poppins-Regular")),
                                       ),
                                     ],
                                   ),
                                 ),

                                 // MySeparator(
                                 //   color: lineColor,
                                 //   height: 1,
                                 // ),
                               ],
                             )))
                   );
                },
              ),
            );
          },
        ));
  }

}
