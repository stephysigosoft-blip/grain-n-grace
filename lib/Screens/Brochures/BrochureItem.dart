import 'package:flutter/material.dart';
class BrochureItem extends StatelessWidget {
  const BrochureItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      margin: EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
      child: ClipRRect(
          borderRadius: BorderRadius.circular(10.0),
          child: Image.asset('lib/Assets/Images/brochure.png',fit: BoxFit.cover,)),
    );
  }
}
