import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Controllers/LoginController.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Resource/colors.dart';

import '../Widgets/GradientButton.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  var phoneController = TextEditingController();
  bool loading = true;
  bool _obscureText = true;
  bool valuefirst = true;
  String password = '';

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  final formKey = GlobalKey<FormState>();

  String? selectedCompany = 'Grain n grace';
  List<String> companyName = ['Grain n grace', 'Grain n grace 2'];

  @override
  void initState() {
    super.initState();
  }

  BaseUrl? url;
  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return Scaffold(
          body: GetBuilder<LoginController>(
        init: LoginController(),
        initState: (_) {},
        builder: (loginController) {
          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            // physics: NeverScrollableScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 275,
                  child: Image.asset(
                    'lib/Assets/Images/login_new.png',
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                const Text(
                  Strings.login,
                  style: TextStyle(
                      color: colorPrimary,
                      fontSize: 20,
                      fontFamily: 'Poppins-Regular',
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 20,
                ),
                const Text(
                  Strings.continueWith,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: colorPrimary,
                      fontSize: 14,
                      fontFamily: 'Poppins-Regular',
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 15),
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(top: 1.h, left: 15, right: 15),
                  padding: EdgeInsets.only(right: 15, bottom: 5),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.all(Radius.circular(80)),
                      border: Border.all(color: Colors.grey.shade300)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      url == null
                          ? SizedBox()
                          : Opacity(
                              opacity: url == null ? 0 : 1,
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(left: 15, top: 10),
                                child: FittedBox(
                                  fit: BoxFit.fitWidth,
                                  child: Text(
                                    "Company Name",
                                    style: TextStyle(
                                        inherit: false,
                                        fontSize: 10,
                                        color: colorPrimary,
                                        fontFamily: 'Poppins-Regular'),
                                  ),
                                ),
                              ),
                            ),
                      SizedBox(
                        height: url == null ? 45 : 30,
                        width: double.infinity,
                        child: DropdownButtonHideUnderline(
                            child: ButtonTheme(
                          alignedDropdown: true,
                          padding: EdgeInsets.zero,
                          child: DropdownButton<BaseUrl>(
                            isExpanded: false,
                            icon: Image.asset(
                                'lib/Assets/Images/upanddownarrow.png',
                                height: 13.0,
                                color: Colors.grey.shade600),
                            iconSize: 24,
                            hint: Text(
                              "Company Name",
                              style: const TextStyle(
                                  fontSize: 14,
                                  color: colorPrimary,
                                  fontFamily: "Poppins-Regular"),
                            ),
                            value: url,
                            style: const TextStyle(
                                fontSize: 14,
                                color: colorPrimary,
                                fontFamily: "Poppins-Regular"),
                            items: [BaseUrl.grainAndGrace, BaseUrl.matrixIndia]
                                .map((BaseUrl value) {
                              return DropdownMenuItem<BaseUrl>(
                                value: value,
                                child: Text(BaseUrlConfig(value).companyName),
                              );
                            }).toList(),
                            onChanged: (BaseUrl? newValue) async {
                              if (newValue != null) {
                                url = newValue;
                                BaseUrlConfig config = BaseUrlConfig(newValue);
                                await ApiConfigs.persistSelectedCompany(
                                    newValue);
                                await savename(
                                    "companyname", config.companyName);
                                setState(() {});
                              }
                            },
                          ),
                        )),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Form(
                      key: formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: loginController.userNameController,
                            style: const TextStyle(color: colorPrimary),
                            cursorColor: Colors.black,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Please enter your name";
                              }
                              if (value.length < 3) {
                                return "Name should contain more than 3 letters";
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              label: const Text(Strings.username),
                              fillColor: Colors.transparent,
                              filled: true,
                              labelStyle: const TextStyle(
                                  fontSize: 14,
                                  color: colorPrimary,
                                  fontFamily: 'Poppins-Regular'),
                              contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              border: InputBorder.none,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(80),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(80),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade300,
                                  )),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(80),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(80),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade300,
                                  )),
                            ),
                            textInputAction: TextInputAction.next,
                          ),
                          const SizedBox(height: 15),
                          TextFormField(
                            controller: loginController.passwordController,
                            keyboardType: TextInputType.text,
                            cursorColor: Colors.black,
                            inputFormatters: <TextInputFormatter>[
                              LengthLimitingTextInputFormatter(16),
                            ],
                            decoration: InputDecoration(
                              contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              labelText: Strings.paswd,
                              fillColor: Colors.white,
                              border: InputBorder.none,
                              filled: true,
                              labelStyle: const TextStyle(
                                  fontFamily: 'Poppins-Regular',
                                  fontSize: 14,
                                  color: colorPrimary),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(80),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(80),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(80),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade300,
                                  )),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(80),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade300,
                                  )),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscureText
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: Colors.grey,
                                ),
                                onPressed: _toggle,
                              ),
                            ),
                            validator: (password) {
                              if (password!.isEmpty) {
                                return Strings.enterpswd;
                              } else if (password.length < 6) {
                                return "Password should atleast 6 character";
                              } else {
                                return null;
                              }
                            },
                            onChanged: (value) => password = value,
                            onSaved: (password) => password = password!,
                            textInputAction: TextInputAction.done,
                            obscureText: _obscureText,
                          ),
                        ],
                      )),
                ),
                Container(
                  margin: EdgeInsets.only(left: 15, right: 15, top: 6.h),
                  child: GradientButton(
                      height: 50,
                      width: double.infinity,
                      onPressed: () {
                        if (url != null) {
                          if (formKey.currentState!.validate()) {
                            loginController.loginUser();
                          }
                        } else {
                          showToast("Please select a company");
                        }
                      },
                      borderRadius: BorderRadius.circular(80),
                      child: Text(Strings.login.toUpperCase(),
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontFamily: 'Poppins-Regular',
                              fontWeight: FontWeight.w600))),
                ),
                const SizedBox(
                  height: 50,
                ),
              ],
            ),
          );
        },
      ));
    });
  }
}
