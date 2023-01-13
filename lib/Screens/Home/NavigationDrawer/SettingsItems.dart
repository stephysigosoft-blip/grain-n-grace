import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

import '../../../Resource/Strings.dart';

class SettingsItem extends StatelessWidget {
  const SettingsItem({Key? key}) : super(key: key);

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
                    Strings.logout,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        SizedBox(
          height: 10,
        )
      ],
    );
  }
}
