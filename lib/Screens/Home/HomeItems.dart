import 'package:dotted_line/dotted_line.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/HomeController.dart';
import 'package:grain_n_grace/Screens/Home/Barchart.dart';
import 'package:grain_n_grace/Screens/Home/LineChart.dart';
import 'package:grain_n_grace/Screens/Home/NavigationDrawer/Cartesian%20Chart.dart';
import 'package:grain_n_grace/Screens/Home/NavigationDrawer/CartesianBarChart.dart';
import 'package:grain_n_grace/Screens/Home/PieChart.dart';
import 'package:intl/intl.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../../Utils/Utils.dart';

class HomeItems extends StatefulWidget {
  const HomeItems({Key? key}) : super(key: key);

  @override
  State<HomeItems> createState() => _HomeItemsState();
}

class _HomeItemsState extends State<HomeItems> with TickerProviderStateMixin {
  HomeController homeController = Get.put(HomeController());
  HelperContrller helperContrller = Get.put(HelperContrller());
  late TabController tabController;
  String value = "";
  String payment = "cash";
  String distributoroutlet = "";
  String monthoutlet = "";
  String distributorsales = "";
  String salesmonth = "";

  String currentMonth = DateFormat.y().format(DateTime.now());

  List<String> list2 = <String>[
    '2020',
    '2021',
    '2022',
    '2023',
    '2024',
    '2025',
    '2026',
    '2027',
    '2028',
    '2029',
    '2030',
  ];

  @override
  void initState() {
    // homeController.pieChart(distributoroutlet, monthoutlet);
    // homeController.collectionChart(distributors, payment, month);
    super.initState();
    tabController = TabController(
      initialIndex: 0,
      length: 2,
      vsync: this,
    );

    tabController.addListener(() {
      if (tabController.indexIsChanging) {
        _addressControllerListener(tabController.index);
      } else {
        _addressControllerListener(tabController.index);
      }
    });
    salesmonth = DateFormat.y().format(DateTime.now());
  }

  void _addressControllerListener(int index) {
    if (index == 0) {
      payment = "cash";
      homeController.collectionChart(
          homeController.distributors, payment, homeController.month);
    } else {
      payment = "cheque";
      homeController.collectionChart(
          homeController.distributors, payment, homeController.month);
    }
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  LineChartBarData? lineChartBarData;

  TabController? _controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() => homeController.mainloading.value
        ? const Center(
            child: CircularProgressIndicator(
              color: colorPrimary,
            ),
          )
        : Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 15,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    width: MediaQuery.of(context).size.width,
                    height: 200,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                Strings.saleschart,
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade800,
                                    fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        DottedLine(
                          direction: Axis.horizontal,
                          lineLength: double.infinity,
                          lineThickness: 1.1,
                          dashLength: 4.0,
                          dashColor: const Color(0xffAD8D14).withOpacity(.5),
                          dashRadius: 0.0,
                          dashGapLength: 4.0,
                          dashGapRadius: 0.0,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: 25,
                              width: 130,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  border: Border.all(
                                      color: colorPrimary.withOpacity(.4)),
                                  color: Color(0xffEDE7D1)),
                              child: Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton(
                                      value: distributorsales.isEmpty
                                          ? homeController.customerName[0]
                                          : distributorsales,
                                      style: TextStyle(
                                          overflow: TextOverflow.ellipsis,
                                          fontFamily: "Poppins-Regular",
                                          fontSize: 12,
                                          color: Colors.grey.shade800),
                                      icon: Container(
                                          margin: EdgeInsets.only(left: 10),
                                          child: const Icon(
                                            Icons.keyboard_arrow_down,
                                            size: 20,
                                          )),
                                      items: homeController.customerName
                                          .map<DropdownMenuItem<String>>(
                                              (String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value),
                                        );
                                      }).toList(),
                                      onChanged: (String? value) {
                                        setState(() {
                                          distributorsales = value!;
                                        });
                                        homeController.lineChart(
                                            distributorsales, salesmonth);
                                      },
                                      isExpanded: true,
                                    ),
                                  )),
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 10),
                              height: 25,
                              width: 80,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  border: Border.all(
                                      color: colorPrimary.withOpacity(.4)),
                                  color: Color(0xffEDE7D1)),
                              child: Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton(
                                      // Initial Value
                                      value: salesmonth.isEmpty
                                          ? list2.contains(currentMonth)
                                              ? currentMonth
                                              : ""
                                          : salesmonth,
                                      style: TextStyle(
                                          overflow: TextOverflow.ellipsis,
                                          fontFamily: "Poppins-Regular",
                                          fontSize: 12,
                                          color: Colors.grey.shade800),

                                      // Down Arrow Icon
                                      icon: Container(
                                          margin: EdgeInsets.only(left: 10),
                                          child: const Icon(
                                            Icons.keyboard_arrow_down,
                                            size: 20,
                                          )),
                                      items: list2
                                          .map<DropdownMenuItem<String>>(
                                              (String val) {
                                        return DropdownMenuItem<String>(
                                          value: val,
                                          child: Text(val),
                                        );
                                      }).toList(),
                                      onChanged: (String? val) {
                                        // This is called when the user selects an item.
                                        setState(() {
                                          salesmonth = val!;
                                        });
                                        homeController.lineChart(
                                            distributorsales, salesmonth);
                                      },
                                      isExpanded: true,
                                      // After selecting the desired option,it will
                                      // change button value to selected value
                                    ),
                                  )),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        GetBuilder<HomeController>(
                          builder: (value) => CartesianChart(),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    width: MediaQuery.of(context).size.width,
                    height: 330,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                Strings.collectionchart,
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade800,
                                    fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        DottedLine(
                          direction: Axis.horizontal,
                          lineLength: double.infinity,
                          lineThickness: 1.1,
                          dashLength: 4.0,
                          dashColor: const Color(0xffAD8D14).withOpacity(.5),
                          dashRadius: 0.0,
                          dashGapLength: 4.0,
                          dashGapRadius: 0.0,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: 25,
                              width: 130,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  border: Border.all(
                                      color: colorPrimary.withOpacity(.4)),
                                  color: Color(0xffEDE7D1)),
                              child: Padding(
                                padding: EdgeInsets.only(left: 10),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton(
                                    // Initial Value
                                    value: homeController.distributors.isEmpty
                                        ? homeController.customerName[0]
                                        : homeController.distributors,
                                    style: TextStyle(
                                        overflow: TextOverflow.ellipsis,
                                        fontFamily: "Poppins-Regular",
                                        fontSize: 12,
                                        color: Colors.grey.shade800),
                                    // Down Arrow Icon
                                    icon: Container(
                                        margin: EdgeInsets.only(left: 10),
                                        child: const Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 20,
                                        )),
                                    items: homeController.customerName
                                        .map<DropdownMenuItem<String>>(
                                            (String value3) {
                                      return DropdownMenuItem<String>(
                                        value: value3,
                                        child: Text(value3),
                                      );
                                    }).toList(),

                                    // Array list of items
                                    onChanged: (String? value3) {
                                      // This is called when the user selects an item.
                                      setState(() {
                                        homeController.distributors = value3!;
                                      });
                                      homeController.collectionChart(
                                          homeController.distributors,
                                          payment,
                                          homeController.month);
                                    },
                                    isExpanded: true,
                                    // After selecting the desired option,it will
                                    // change button value to selected value
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 10),
                              height: 25,
                              width: 110,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  border: Border.all(
                                      color: colorPrimary.withOpacity(.4)),
                                  color: Color(0xffEDE7D1)),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton(
                                    // Initial Value
                                    value: homeController.month.isEmpty
                                        ? currentMonth
                                        : homeController.month,
                                    style: TextStyle(
                                        overflow: TextOverflow.ellipsis,
                                        fontFamily: "Poppins-Regular",
                                        fontSize: 12,
                                        color: Colors.grey.shade800),

                                    // Down Arrow Icon
                                    icon: Container(
                                        margin: EdgeInsets.only(right: 5),
                                        child: const Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 20,
                                        )),
                                    items: list2.map<DropdownMenuItem<String>>(
                                        (String val4) {
                                      return DropdownMenuItem<String>(
                                        value: val4,
                                        child: Text(val4),
                                      );
                                    }).toList(),

                                    // Array list of items
                                    onChanged: (String? val4) {
                                      // This is called when the user selects an item.
                                      setState(() {
                                        homeController.month = val4!;
                                      });
                                      homeController.collectionChart(
                                          homeController.distributors,
                                          payment,
                                          homeController.month);
                                    },
                                    isExpanded: true,
                                    // After selecting the desired option,it will
                                    // change button value to selected value
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 10, right: 10, left: 10),
                          color: Color(0xffAF7900).withOpacity(.2),
                          padding: EdgeInsets.only(top: 10),
                          width: 400,
                          height: 48,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 80),
                            child: SizedBox(
                              width: 110,
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: TabBar(
                                    isScrollable: true,
                                    labelColor: tabController.index == 0
                                        ? Colors.white
                                        : Colors.black,
                                    indicator: BoxDecoration(
                                        color: colorPrimary,
                                        borderRadius: BorderRadius.circular(5)),
                                    unselectedLabelColor: Colors.grey,
                                    controller: tabController,
                                    tabs: [
                                      Text(
                                        "Cash",
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontFamily: "Poppins-Regular"),
                                      ),
                                      Text("Cheque",
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontFamily: "Poppins-Regular",
                                          )),
                                    ]),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Expanded(
                            child: TabBarView(
                                controller: tabController,
                                children: [
                              Container(
                                  margin: EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 15),
                                  width: 400,
                                  child: GetBuilder<HomeController>(
                                    builder: (value) => CartesianBarChart(),
                                  )),
                              Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 15),
                                width: 400,
                                child: CartesianBarChart(),
                              ),
                            ]))
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    width: MediaQuery.of(context).size.width,
                    height: 235,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                Strings.outlesschart,
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade800,
                                    fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        DottedLine(
                          direction: Axis.horizontal,
                          lineLength: double.infinity,
                          lineThickness: 1.1,
                          dashLength: 4.0,
                          dashColor: const Color(0xffAD8D14).withOpacity(.5),
                          dashRadius: 0.0,
                          dashGapLength: 4.0,
                          dashGapRadius: 0.0,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: 25,
                              width: 130,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  border: Border.all(
                                      color: colorPrimary.withOpacity(.4)),
                                  color: Color(0xffEDE7D1)),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton(
                                    // Initial Value
                                    value: distributoroutlet.isEmpty
                                        ? homeController
                                                .secondaryCustomerName[0] ??
                                            ""
                                        : distributoroutlet,
                                    style: TextStyle(
                                        overflow: TextOverflow.ellipsis,
                                        fontFamily: "Poppins-Regular",
                                        fontSize: 12,
                                        color: Colors.grey.shade800),

                                    // Down Arrow Icon
                                    icon: Container(
                                        margin: EdgeInsets.only(left: 10),
                                        child: const Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 20,
                                        )),
                                    items: homeController.secondaryCustomerName
                                        .map<DropdownMenuItem<String>>(
                                            (String value6) {
                                      return DropdownMenuItem<String>(
                                        value: value6,
                                        child: Text(value6),
                                      );
                                    }).toList(),

                                    // Array list of items
                                    onChanged: (String? value6) {
                                      // This is called when the user selects an item.
                                      setState(() {
                                        distributoroutlet = value6!;
                                      });
                                      homeController.pieChart(
                                          distributoroutlet, monthoutlet);
                                    },
                                    isExpanded: true,
                                    // After selecting the desired option,it will
                                    // change button value to selected value
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 10),
                              height: 25,
                              width: 80,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  border: Border.all(
                                      color: colorPrimary.withOpacity(.4)),
                                  color: Color(0xffEDE7D1)),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton(
                                    // Initial Value
                                    value: monthoutlet.isEmpty
                                        ? list2.contains(currentMonth)
                                            ? currentMonth
                                            : ""
                                        : monthoutlet,
                                    style: TextStyle(
                                        overflow: TextOverflow.ellipsis,
                                        fontFamily: "Poppins-Regular",
                                        fontSize: 12,
                                        color: Colors.grey.shade800),

                                    // Down Arrow Icon
                                    icon: Container(
                                        margin: EdgeInsets.only(left: 10),
                                        child: const Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 20,
                                        )),
                                    items: list2.map<DropdownMenuItem<String>>(
                                        (String val5) {
                                      return DropdownMenuItem<String>(
                                        value: val5,
                                        child: Text(val5),
                                      );
                                    }).toList(),

                                    // Array list of items
                                    onChanged: (String? val5) {
                                      // This is called when the user selects an item.
                                      setState(() {
                                        monthoutlet = val5!;
                                      });
                                      homeController.pieChart(
                                          distributoroutlet, monthoutlet);
                                    },
                                    isExpanded: true,
                                    // After selecting the desired option,it will
                                    // change button value to selected value
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          width: MediaQuery.of(context).size.width,
                          height: 130,
                          child: PieCharts(),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
          ));
  }
}
