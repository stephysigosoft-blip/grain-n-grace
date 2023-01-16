import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:grain_n_grace/Screens/404Error/404Error.dart';
import 'package:grain_n_grace/Screens/ChefPerfomance/ChefPerfomence.dart';
import 'package:grain_n_grace/Screens/CollectionOfPayment/CollectionOfPaymentCash.dart';

import 'package:grain_n_grace/Screens/DailyConsolidation/DailyConsolidation.dart';
import 'package:grain_n_grace/Screens/Entry/Entry.dart';
import 'package:grain_n_grace/Screens/Expense/Expense.dart';
import 'package:grain_n_grace/Screens/Home/Home.dart';
import 'package:grain_n_grace/Screens/Leave/Leave.dart';
import 'package:grain_n_grace/Screens/LeaveApplication/LeaveApplication.dart';
import 'package:grain_n_grace/Screens/NewCompetitorAnalysis/NewCompetitorAnalysis.dart';
import 'package:grain_n_grace/Screens/NewExpenseReimbursment/NewExpenseReimbursment.dart';
import 'package:grain_n_grace/Screens/NewProductDemo/NewProductDemo.dart';
import 'package:grain_n_grace/Screens/NoDataFound/NoDataFound.dart';
import 'package:grain_n_grace/Screens/NoInternetConnection/NoInternetConnection.dart';
import 'package:grain_n_grace/Screens/PaymentView/PaymentView.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/PrimaryCustomersListing.dart';

import 'package:grain_n_grace/Screens/Stock/LiveStock.dart';

import 'package:grain_n_grace/Screens/Stock/ViewStockReturn.dart';
import 'package:grain_n_grace/Screens/TodaysVisit/TodaysVisit.dart';
import 'package:grain_n_grace/Screens/TodaysVisit/TodaysVisitAdd.dart';
import 'package:grain_n_grace/Screens/ViewCompetitorAnalysis/ViewCompetitorAnalysis.dart';
import 'package:grain_n_grace/Screens/ViewLeaveApplication.dart/ViewLeaveApp.dart';
import 'package:grain_n_grace/Screens/ViewProductDemo/ProductDemoFeedback.dart';
import 'package:grain_n_grace/Screens/ViewProductDemoFeedBack/ViewProductDemoFeedback.dart';
import 'package:grain_n_grace/Screens/ViewRoutePlan/ViewRoutePlan.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'Resource/colors.dart';
import 'Screens/Budget/BudgetVersusActual.dart';
import 'Screens/CollectionOfPayment/CollectionOfPaymentCheque.dart';
import 'Screens/Customer/CustomerDetails.dart';
import 'Screens/Customer/CustomerLists.dart';
import 'Screens/DailySales/DailySales.dart';
import 'Screens/ExpenseReimbursement/ViewExpenseReimbursement.dart';
import 'Screens/Feedback/ReviewFeedback.dart';

import 'Screens/Forecast/ItemWiseForecast.dart';
import 'Screens/Login/Login.dart';
import 'Screens/Order/PrimaryOrderLists.dart';
import 'Screens/PrimaryCustomer/NewPrimaryCustomer.dart';
import 'Screens/PrimaryCustomer/PrimaryCustomersListing.dart';
import 'Screens/PrimaryCustomer/ViewPrimarySales.dart';

import 'Screens/SecondaryCustomer/NewSecondaryCustomer.dart';
import 'Screens/Splash/Splash.dart';

import 'Screens/ViewProductDemo/ViewProductDemo.dart';
import 'Utils/Utils.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grain n Grace',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: colorPrimary,
        backgroundColor: Colors.white,
        fontFamily: "Poppins",
        textTheme: TextTheme(
          bodyText2: const TextStyle(
            fontSize: 14.0,
          ),
          bodyText1: TextStyle(
            fontSize: 14.0,
            color: colorPrimary,
          ),
        ),
        primarySwatch: Colors.brown,
      ),
      initialRoute: isInDebugMode ? Splash.routeName : Splash.routeName,
      routes: {
        Splash.routeName: (context) => ViewCompetitorAnalysis()

        // Splash.routeName: (context) => CustomerDetails(),

        // Splash.routeName: (context) => ViewExpenseReimbursement(),
      },
      navigatorObservers: <NavigatorObserver>[MyRouteObserver()],
      builder: EasyLoading.init(),
    );
  }
}

class MyRouteObserver extends RouteObserver {
  void saveLastRoute(String lastRoute) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('last_route', lastRoute);
  }
}
