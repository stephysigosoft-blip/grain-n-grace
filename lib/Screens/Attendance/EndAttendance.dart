// // ignore_for_file: prefer_const_constructors

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/src/foundation/key.dart';
// import 'package:flutter/src/widgets/container.dart';
// import 'package:flutter/src/widgets/framework.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_navigation/get_navigation.dart';
// import 'package:sizer/sizer.dart';
// import 'package:table_calendar/table_calendar.dart';

// import '../../Resource/Strings.dart';
// import '../../Resource/colors.dart';
// import '../Notifications/NotificationsListing.dart';

// class EndAttendance extends StatefulWidget {
//   const EndAttendance({Key? key}) : super(key: key);

//   @override
//   State<EndAttendance> createState() => _EndAttendanceState();
// }

// class _EndAttendanceState extends State<EndAttendance> {
//   bool checkbox1 = false;
//   bool checkbox11 = false;
//   void _onDaySelected(DateTime day, DateTime focusedDay) {
//     setState(() {
//       today = day;
//     });
//   }

//   DateTime today = DateTime.now();
//   @override
//   Widget build(BuildContext context) {
//     return Sizer(
//         builder: (context, orientation, deviceType) => Scaffold(
//               appBar: AppBar(
//                 backgroundColor: colorPrimary,
//                 titleSpacing: 0,
//                 elevation: 1,
//                 centerTitle: false,
//                 leading: InkWell(
//                   onTap: () {
//                     Get.back();
//                   },
//                   child: const Icon(
//                     Icons.arrow_back_ios,
//                     color: Colors.white,
//                   ),
//                 ),
//                 title: Text(
//                   Strings.dailyAttendance,
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontFamily: 'Poppins-Regular',
//                       fontWeight: FontWeight.bold),
//                 ),
//                 actions: [
//                   InkWell(
//                     onTap: () {
//                       Get.to(NotificationsListing());
//                     },
//                     child: Container(
//                       margin: EdgeInsets.only(right: 15),
//                       child: Image.asset(
//                         'lib/Assets/Images/bell.png',
//                         width: 25,
//                         height: 25,
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//               backgroundColor: bgGray,
//               body: Container(
//                 width: MediaQuery.of(context).size.width,
//                 height: MediaQuery.of(context).size.height,
//                 child: SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       SizedBox(
//                         height: 10,
//                       ),
//                       Container(
//                         margin: EdgeInsets.symmetric(horizontal: 20),
//                         width: MediaQuery.of(context).size.width,
//                         height: 350,
//                         decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(10)),
//                         child: Center(
//                           child: TableCalendar(
//                             rowHeight: 43,
//                             availableGestures: AvailableGestures.all,
//                             calendarFormat: CalendarFormat.month,
//                             calendarStyle: CalendarStyle(
//                                 markerDecoration:
//                                     BoxDecoration(color: Color(0xffAD8D14))),
//                             locale: "en_US",
//                             headerStyle: HeaderStyle(
//                                 formatButtonVisible: false,
//                                 titleCentered: true),
//                             focusedDay: today,
//                             firstDay: DateTime.utc(2015, 10, 16),
//                             lastDay: DateTime.utc(2030, 3, 14),
//                             onDaySelected: _onDaySelected,
//                             selectedDayPredicate: (day) =>
//                                 isSameDay(day, today),
//                           ),
//                         ),
//                       ),
//                       SizedBox(
//                         height: 30,
//                       ),
//                       Container(
//                         margin: EdgeInsets.symmetric(horizontal: 20),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           // ignore: prefer_const_literals_to_create_immutables
//                           children: [
//                             Text(
//                               "Mark Attendance",
//                               style: TextStyle(
//                                   fontFamily: 'Poppins-Regular',
//                                   fontSize: 13,
//                                   fontWeight: FontWeight.bold),
//                             ),
//                             Text(
//                               "6 July 2022, 10:00AM",
//                               style: TextStyle(
//                                 fontFamily: 'Poppins-Regular',
//                                 fontSize: 12,
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       SizedBox(
//                         height: 20,
//                       ),
//                       Container(
//                         margin: EdgeInsets.symmetric(horizontal: 20),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               "Working Time",
//                               style: TextStyle(
//                                   fontSize: 13,
//                                   fontFamily: "Poppins-Regular",
//                                   fontWeight: FontWeight.bold),
//                             ),
//                             Row(
//                               children: [
//                                 Checkbox(
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(3),
//                                   ),
//                                   activeColor: Colors.amber,
//                                   value: checkbox1,
//                                   onChanged: (value) {
//                                     //value may be true or false
//                                     setState(() {
//                                       checkbox1 = !checkbox1;
//                                     });
//                                   },
//                                 ),
//                                 Text(
//                                   "First half",
//                                   style: TextStyle(
//                                       fontFamily: "'Poppins-Regular",
//                                       color: Colors.grey.shade800),
//                                 )
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Checkbox(
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(3),
//                                   ),
//                                   activeColor: Colors.amber,
//                                   value: checkbox11,
//                                   onChanged: (value) {
//                                     //value may be true or false
//                                     setState(() {
//                                       checkbox11 = !checkbox11;
//                                     });
//                                   },
//                                 ),
//                                 Text(
//                                   "Second half",
//                                   style: TextStyle(
//                                       fontFamily: "'Poppins-Regular",
//                                       color: Colors.grey.shade800),
//                                 )
//                               ],
//                             )
//                           ],
//                         ),
//                       ),
//                       SizedBox(
//                         height: 10,
//                       ),
//                       Container(
//                         margin: EdgeInsets.symmetric(horizontal: 30),
//                         width: MediaQuery.of(context).size.width,
//                         height: 40,
//                         decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(20),
//                             border: Border.all(color: Colors.grey.shade400),
//                             color: Colors.white),
//                         child: Padding(
//                           padding: const EdgeInsets.only(left: 15),
//                           child: TextField(
//                             decoration: InputDecoration(
//                               hintText: "Comments",
//                               hintStyle: TextStyle(
//                                   fontFamily: "Poppins-Regular", fontSize: 13),
//                               border: InputBorder.none,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(
//                         height: 40,
//                       ),
//                       Container(
//                         margin: EdgeInsets.symmetric(horizontal: 30),
//                         height: 40,
//                         width: MediaQuery.of(context).size.width,
//                         decoration: BoxDecoration(
//                             color: Color(0xff554625),
//                             borderRadius: BorderRadius.circular(20)),
//                         child: Center(
//                           child: Text(
//                             "END DAY",
//                             style: TextStyle(
//                                 fontFamily: "Poppins-Regular",
//                                 fontSize: 14,
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold),
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//             ));
//   }
// }
