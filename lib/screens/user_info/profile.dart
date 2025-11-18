import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:survey_cam_2/main.dart';
import 'package:survey_cam_2/shared/interface/user-interface.dart';

class ProfileScreen extends StatefulWidget {
  final UserModel model;
  ProfileScreen({required this.model});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.grey[200],
        onPressed: () async {
          var prefs = await SharedPreferences.getInstance();
          prefs.setBool("isLoggedIn", false);
          Navigator.of(context).pop();
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => MyApp()),
            (route) => false,
          );
        },
        label: const Text("Log-Out"),
        icon: const Icon(Icons.logout_outlined),
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
            )),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  color: Colors.white,
                  shadowColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  elevation: 2,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: screenSize.height * 0.015,
                        horizontal: screenSize.width * 0.05),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Personal Details",
                            style: TextStyle(
                                fontSize: screenSize.height * 0.03,
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
                                color: Colors.black)),
                        SizedBox(
                          height: screenSize.height * 0.02,
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.person_2_outlined,
                              size: screenSize.height * 0.03,
                            ),
                            SizedBox(
                              width: screenSize.width * 0.025,
                            ),
                            Expanded(
                              child: Text(widget.model.userName,
                                  style: TextStyle(
                                      fontSize: screenSize.height * 0.025,
                                      fontFamily: "Montserrat",
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black)),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: screenSize.height * 0.01,
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: screenSize.height * 0.03,
                            ),
                            SizedBox(
                              width: screenSize.width * 0.02,
                            ),
                            Expanded(
                              child: Text(widget.model.userPhone,
                                  style: TextStyle(
                                      fontSize: screenSize.height * 0.025,
                                      fontFamily: "Montserrat",
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: screenSize.height * 0.02,
                ),
                Card(
                  color: Colors.white,
                  shadowColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  elevation: 2,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: screenSize.height * 0.015,
                        horizontal: screenSize.width * 0.05),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Security",
                                style: TextStyle(
                                    fontSize: screenSize.height * 0.03,
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black)),
                            IconButton(
                              icon: Icon(_obscureText
                                  ? Icons.visibility
                                  : Icons.visibility_off),
                              onPressed: () async {
                                setState(() {
                                  _obscureText = !_obscureText;
                                });
                              },
                            ),
                          ],
                        ),
                        SizedBox(
                          height: screenSize.height * 0.02,
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.security,
                              size: screenSize.height * 0.03,
                            ),
                            SizedBox(
                              width: screenSize.width * 0.02,
                            ),
                            Expanded(
                              // Wrap the Text widget with Expanded
                              child: Text(
                                _obscureText
                                    ? ("*" * widget.model.webPass.length)
                                    : widget.model.webPass,
                                style: TextStyle(
                                  fontSize: screenSize.height * 0.025,
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ), // Handle overflow by ellipsis
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: screenSize.height * 0.01,
                        ),
                        // _obscureText == false
                        //     ? Row(
                        //         mainAxisAlignment: MainAxisAlignment.end,
                        //         children: [
                        //           ElevatedButton(
                        //               onPressed: () {
                        //                 Navigator.push(
                        //                   context,
                        //                   MaterialPageRoute(
                        //                       builder: (context) =>
                        //                           PasswordPage(
                        //                               phoneNumber: widget
                        //                                   .model.userPhone)),
                        //                 );
                        //               },
                        //               style: ElevatedButton.styleFrom(
                        //                   elevation: 0,
                        //                   backgroundColor: Colors.transparent,
                        //                   shape: RoundedRectangleBorder(
                        //                       borderRadius:
                        //                           BorderRadius.circular(2))),
                        //               child: Text(
                        //                 "Edit",
                        //                 style: TextStyle(
                        //                     fontFamily: 'Montserrat',
                        //                     fontSize: screenSize.height * 0.025,
                        //                     color: Colors.blue),
                        //               )),
                        //         ],
                        //       )
                        //     : Container()
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: screenSize.height * 0.02,
                ),
                Card(
                  color: Colors.white,
                  shadowColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  elevation: 2,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: screenSize.height * 0.015,
                        horizontal: screenSize.width * 0.05),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("App Usage",
                            style: TextStyle(
                                fontSize: screenSize.height * 0.03,
                                fontFamily: "Montserrat",
                                fontWeight: FontWeight.w600,
                                color: Colors.black)),
                        SizedBox(
                          height: screenSize.height * 0.02,
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.photo_camera_outlined,
                              size: screenSize.height * 0.03,
                            ),
                            SizedBox(
                              width: screenSize.width * 0.02,
                            ),
                            Expanded(
                              child: Text(
                                "Image Taken: ${widget.model.takenSave}",
                                style: TextStyle(
                                  fontSize: screenSize.height * 0.025,
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: screenSize.height * 0.01,
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.photo_filter_sharp,
                              size: screenSize.height * 0.03,
                            ),
                            SizedBox(
                              width: screenSize.width * 0.02,
                            ),
                            Expanded(
                              child: Text(
                                  "Image Edited: ${widget.model.editedSave}",
                                  style: TextStyle(
                                      fontSize: screenSize.height * 0.025,
                                      fontFamily: "Montserrat",
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
