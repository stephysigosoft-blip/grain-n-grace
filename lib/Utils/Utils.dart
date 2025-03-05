import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

saveObject(String key, value) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, json.encode(value));
  } catch (e) {
    throw e;
  }
}

savename(String key, value) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, json.encode(value));
  } catch (e) {
    throw e;
  }
}

getSavedObject(String key) async {
  final prefs = await SharedPreferences.getInstance();
  var data = prefs.getString(key);
  return data != null ? json.decode(data) : null;
}

// Future<String> getSessionId() async {
//   var user = await getSavedObject("@user");
//   if (user != null) {
//     Data _user = Data.fromJson(user);
//     return _user.token;
//   } else {
//     return null;
//   }
// }

bool get isInDebugMode {
  bool inDebugMode = false;
  assert(inDebugMode = true);
  return inDebugMode;
}

removename(String key) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  } catch (e) {
    throw e;
  }
}

clearStorage() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  } catch (e) {
    throw e;
  }
}

showErrorMessage(error) {
  if (isInDebugMode) {
    print("Error is :" + error.toString());
  }
  if (!error.toString().contains("setState()")) {
    if (error is DioError) {
      DioError e = error;
      print("Error is :" + error.response!.data.toString());
      var message = e.response!.data["exception"];
      if (message == null) {
        message = e.response!.data["exception"];
        if (message == null) {
          message = "Oops Something went wrong try again !!";
        }
      } else {
        message = e.response!.data["exception"];
      }
      Fluttertoast.showToast(
        msg: message.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.black,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    } else {
      Fluttertoast.showToast(
        msg: error?.toString() ?? "Oops Something went wrong try again !!",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.black,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }
}

showToast(String message) {
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.black,
      textColor: Colors.white,
      fontSize: 16.0);
}

RichText getRequiredLabel(String fieldName) {
  return RichText(
      text: TextSpan(
          style: TextStyle(color: Colors.black),
          text: fieldName,
          children: [
        TextSpan(text: ' *', style: TextStyle(color: Colors.red))
      ]));
}
 void onSharePDFFile(BuildContext context, String pdfFilePath) async {
    final box = context.findRenderObject() as RenderBox?;
    try {
      final pdfFile = File(pdfFilePath);
      if (!await pdfFile.exists()) {
       showToast("PDF file not found!");
        
        return;
      }
       await Share.shareXFiles(
        [
          XFile(pdfFilePath),
        ],
        sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
      );

    } catch (e) {
    showToast( "Failed to share PDF file: $e");
    }
  }


void handleStatusCode(int statusCode) {
  switch (statusCode) {
    case 500:
      showToast("Internal Server Error (500): Something went wrong on the server.");
      break;
    case 404:
      showToast("Not Found (404): The requested resource was not found.");
      break;
    case 422:
      showToast("Unprocessable Entity (422): The request was well-formed but was unable to be followed due to semantic errors.");
      break;
    case 400:
      showToast("Bad Request (400): The server could not understand the request due to invalid syntax.");
      break;
    default:
      showToast("Unknown Status Code ($statusCode): No specific message for this code.");
  }
}

Future<String> getFilePath() async {
  final directory = await getApplicationDocumentsDirectory();
  return "${directory.path}/data.pdf";
}

// Future<void> saveFile() async {
//   String filePath = await getFilePath();
//
//   // You can now use this filePath to save or read your file
//   File file = File(filePath);
//
//   // For example, if you want to write data to the file:
//   await file.writeAsBytes(""); // Replace with your actual data
// }




