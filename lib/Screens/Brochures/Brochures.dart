import 'package:flutter/material.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import 'BrochureItem.dart';
class Brochures extends StatefulWidget {
  const Brochures({Key? key}) : super(key: key);

  @override
  State<Brochures> createState() => _BrochuresState();
}

class _BrochuresState extends State<Brochures> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        title:  Text(Strings.brochures,
          style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontFamily: 'Poppins-Regular',
              fontWeight: FontWeight.bold
          ),),

        actions: [
          InkWell(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => NotificationsListing(),
              ));
            },
            child:
            Container(
              margin: EdgeInsets.only(right: 15),
              child: Image.asset('lib/Assets/Images/bell.png',width: 25,height: 25,),
            ),)


        ],
      ),
      body: ListView.builder(
        itemCount: 2,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return BrochureItem();
        },
      ),

    );
  }
}
