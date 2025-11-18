import 'dart:io';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:gal/gal.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image/image.dart' as img;
import 'package:share_plus/share_plus.dart';
import 'dart:ui' as ui;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:survey_cam_2/screens/admin/code_gernerator.dart';
import 'package:survey_cam_2/screens/pop-up/plate_color.dart';
import 'package:survey_cam_2/screens/pop-up/setting.dart';
import 'package:survey_cam_2/screens/user_info/profile.dart';
import 'package:survey_cam_2/shared/interface/user-interface.dart';
import 'package:permission_handler/permission_handler.dart'
    as permission_handler;
import 'package:path/path.dart' as path;
import 'package:survey_cam_2/shared/service/check_login.dart';

class CaptureAndStampImage extends StatefulWidget {
  final UserModel user;
  CaptureAndStampImage({required this.user});
  @override
  _CaptureAndStampImageState createState() => _CaptureAndStampImageState();
}

class _CaptureAndStampImageState extends State<CaptureAndStampImage> {
  TextEditingController _txtVehicleNumber = TextEditingController();
  double size = 12;
  int photoTaken = 0;
  int photoEdited = 0;
  int takenSave = 0;
  int editedSave = 0;
  String selectedResolution = "800*600";
  String selectedFont = "Default";
  final GlobalKey key = GlobalKey();
  final ImagePicker _picker = ImagePicker();
  XFile? _image;
  late String plateName = "Non Transport";
  late Color plateColor = Colors.white;
  late Color currentColor = Colors.orange;
  late Color pickerColor = Colors.purple;
  bool? isChecked = true;
  bool? isfolder = true;
  List<XFile>? _selectedImages;
  List<String> resizeList = <String>[
    "1600*1200",
    "1280*960",
    "1024*768",
    "800*600",
    "640*480"
  ];
  bool? isSeparate = false; // for saving image separately
  bool? isLocation = false; // for having location stamp
  bool? isDate = true; // for not having date time stamp
  bool? isName = false; // for saving folder value
  bool? isPlate = false;
  bool? isGallery = false;
  bool? isFirestore = false;

  Future<void> _captureImage() async {
    _saveImage();
    // getLocation();
    final XFile? image = await _picker.pickImage(
        source: isGallery == false ? ImageSource.camera : ImageSource.gallery);
    setState(() {
      // _reimage = _resizeImage(image);
      _image = image;
    });
    // if (image != null) {
    //   File imageFile = File(image.path);
    //   List<int> imageBytes = await imageFile.readAsBytes();
    //   // Extract EXIF metadata using the exif package
    //   List<int> data = await imageFile.readAsBytes();
    //   Map<String, dynamic>? exifData = await readExifFromBytes(data);
    //   _imageMetadata = exifData;
    //   exifData?['EXIF DateTimeOriginal'] = DateTime.now().toString() as IfdTag;
    //   print(exifData!.toString());
    // }
  }

  Future<File> _resizeImage(
      Uint8List imageData, String originalImagePath) async {
    final img.Image originalImage = img.decodeImage(imageData)!;

    // int originalWidth = originalImage1.width;
    // int originalHeight = originalImage1.height;
    int targetWidth = 0;
    int targetHeight = 0;
    int height;
    int width;
    if (selectedResolution == "1600*1200") {
      height = 1600;
      width = 1200;
    } else if (selectedResolution == "1280*960") {
      height = 1280;
      width = 960;
    } else if (selectedResolution == "1024*768") {
      height = 1024;
      width = 768;
    } else if (selectedResolution == "640*480") {
      height = 640;
      width = 480;
    } else {
      height = 800;
      width = 600;
    }

    // if (selectedResolution == "1600*1200") {
    //   if (originalImage.width > originalImage.height) {
    //     if (originalImage.width > height) {
    //       targetWidth = height;
    //       targetHeight = width;
    //     } else {
    //       targetWidth = width;
    //       targetHeight = height;
    //     }
    //   } else {
    //     if (originalImage.height > height) {
    //       targetWidth = width;
    //       targetHeight = height;
    //     }
    //     // else {
    //     //   if (originalImage.height < height) {
    //     //   } else {
    //     //     targetWidth = height;
    //     //     targetHeight = width;
    //     //   }
    //     // }
    //   }
    // } else {
    if (originalImage.width > originalImage.height) {
      if (originalImage.width > height) {
        targetWidth = height;
        targetHeight = width;
      } else {
        targetWidth = width;
        targetHeight = height;
      }
    } else {
      if (originalImage.height > height) {
        targetWidth = width;
        targetHeight = height;
      } else {
        targetWidth = height;
        targetHeight = width;
      }
    }
    // }

    // Get the format of the original image (jpg, png, etc.)
    // String originalImageFormat = path.extension(originalImagePath).toLowerCase();

    // Compress and resize the image
    List<int> resizedImageBytes = await FlutterImageCompress.compressWithList(
      imageData,
      minHeight: targetHeight,
      minWidth: targetWidth,
      format: CompressFormat.jpeg,
    );

    //  final int targetWidth = 800; // Adjust this to your desired width
    //  final int targetHeight = 600; // Adjust this to your desired height

    // final img.Image originalImage =
    //     img.decodeImage(originalImageFile.readAsBytesSync())!;

    // Resize the image
    // // print("ok");
    // final img.Image resizedImage =
    //     img.copyResize(originalImage, width: targetWidth, height: targetHeight);
    // print("ok2");
    // Generate the path for the resized image
    // Generate the path for the resized image
    final String resizedImagePath = path.withoutExtension(
            originalImagePath) // Remove the original extension
        // .replaceAll(RegExp(r'[^a-zA-Z0-9]'),
        //     '_') // Replace non-alphanumeric characters
        // .replaceAll(
        //     '_', '__') // Replace underscores with double underscores
        +
        '_resized.jpg'; // Concatenate with '_resized.jpg' as the new extension
    // print("ok3");
    final File resizedImageFile = File(resizedImagePath);
    // print("ok4");
    // Convert the resized image to bytes without saving it
    // List<int> resizedImageBytes = img.encodeJpg(resizedImage);
    // print("ok5");
    // Save the resized image to a temporary file (if needed)
    await resizedImageFile.writeAsBytes(resizedImageBytes);
    // print("ok6");
    return resizedImageFile;
  }

  Future<void> _saveImage() async {
    // Check if permission is granted
    var status = await permission_handler.Permission.storage.status;
    if (status.isGranted) {
      // Your image-saving logic here
      print("Permission granted");
    } else {
      // If permission is not granted, request it
      var result = await permission_handler.Permission.storage.request();

      if (result.isGranted) {
        // Your image-saving logic here after permission is granted
        print("Permission granted");
      } else {
        // Handle the case where permission is denied or not permanently denied
        if (result.isDenied) {
          print('Permission denied');
        } else if (result.isPermanentlyDenied) {
          // Handle the case where permission is permanently denied
          print('Permission permanently denied');
        }
      }
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    CheckLoginLogic.getLocation();
    // _saveImage();
    getValue();
    CheckLoginLogic.currentLocation;
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return Scaffold(
      floatingActionButton: Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white,
              width: screenSize.width * 0.006,
            ),
            borderRadius: BorderRadius.circular(screenSize.height *
                0.05), // Adjust the value based on your preference
          ),
          child: SpeedDial(
            // childMargin: EdgeInsets.all(10),
            icon: (Icons.menu_book),
            iconTheme: const IconThemeData(color: Colors.white),
            backgroundColor: Colors.black,
            overlayColor: Colors.black,
            overlayOpacity: 0.4,
            childrenButtonSize:
                Size(screenSize.width * 0.15, screenSize.height * 0.1),

            children: [
              SpeedDialChild(
                shape: const CircleBorder(),
                child: const Icon(Icons.image_search),
                label: "Pick Images",
                labelStyle: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: screenSize.height * 0.022,
                    fontWeight: FontWeight.w500),
                onTap: () {
                  _pickImages();
                },
              ),
              SpeedDialChild(
                shape: const CircleBorder(),
                child: const Icon(Icons.share),
                label: "Share Images",
                labelStyle: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: screenSize.height * 0.022,
                    fontWeight: FontWeight.w500),
                onTap: () {
                  if (_selectedImages != null) {
                    _shareImages();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('No Images Selected')));
                  }
                },
              ),
              SpeedDialChild(
                shape: const CircleBorder(),
                child: const Icon(Icons.settings),
                label: "Settings",
                labelStyle: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: screenSize.height * 0.022,
                    fontWeight: FontWeight.w500),
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return SettingDialog(
                          onCheckbox1Changed: (value) async {
                            setState(() {
                              isSeparate = value;
                            });
                            var prefs = await SharedPreferences.getInstance();
                            prefs.setBool('separate', isSeparate!);
                          },
                          onCheckbox2Changed: (value) async {
                            setState(() {
                              isLocation = value;
                            });
                            if (value) {
                              CheckLoginLogic.getLocation();
                              print("2");
                            }
                            var prefs = await SharedPreferences.getInstance();
                            prefs.setBool('location', isLocation!);
                          },
                          onCheckbox3Changed: (value) async {
                            setState(() {
                              isDate = value;
                            });
                            var prefs = await SharedPreferences.getInstance();
                            prefs.setBool('date', isDate!);
                          },
                          onCheckbox4Changed: (value) async {
                            setState(() {
                              isPlate = value;
                            });
                            var prefs = await SharedPreferences.getInstance();
                            prefs.setBool('plate', isPlate!);
                          },
                          onCheckbox5Changed: (value) async {
                            setState(() {
                              isName = value;
                            });
                            var prefs = await SharedPreferences.getInstance();
                            prefs.setBool('name', isName!);
                          },
                          onCheckbox6Changed: (value) async {
                            setState(() {
                              isGallery = value;
                            });
                            var prefs = await SharedPreferences.getInstance();
                            prefs.setBool('gallery', isGallery!);
                          },
                          onCheckbox7Changed: (value) async {
                            setState(() {
                              isFirestore = value;
                            });
                            var prefs = await SharedPreferences.getInstance();
                            prefs.setBool('firestore', isFirestore!);
                          },
                          onFontChanged: (value) async {
                            setState(() {
                              selectedFont = value;
                            });
                            var prefs = await SharedPreferences.getInstance();
                            prefs.setString('font', selectedFont);
                          },
                          onSizeChanged: (value) async {
                            setState(() {
                              size = value;
                            });
                            var prefs = await SharedPreferences.getInstance();
                            prefs.setDouble('fontSize', size);
                          },
                        );
                      });
                },
              ),
              SpeedDialChild(
                shape: const CircleBorder(),
                child: const Icon(Icons.info_outline),
                label: "Help",
                labelStyle: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: screenSize.height * 0.022,
                    fontWeight: FontWeight.w500),
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          // contentPadding: EdgeInsets.symmetric(vertical: 100.0),
                          title: Text(
                            "Help",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontFamily: "Montserrat",
                                fontSize: screenSize.height * 0.03,
                                fontWeight: FontWeight.w500),
                          ),
                          content: Container(
                            height: 400,
                            // width: 500,
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  Text(
                                    "1. This application is use to save photo with DateTime Stamp, GPS Location Stamp and Vehicle Number Stamp.",
                                    style: TextStyle(
                                        fontFamily: "Montserrat",
                                        fontSize: screenSize.height * 0.019,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(
                                      height: screenSize.height * 0.0125,
                                      child: const Divider(
                                        color: Colors.grey,
                                        thickness: 0.5,
                                      )),
                                  Text(
                                    "2. Prefered Vehicle Number and image will be saved in named folder. To remove the Vehicle Number stamp from image, uncheck the box at the right side of the Vehicle Number field.",
                                    style: TextStyle(
                                        fontFamily: "Montserrat",
                                        fontSize: screenSize.height * 0.019,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(
                                      height: screenSize.height * 0.0125,
                                      child: const Divider(
                                        color: Colors.grey,
                                        thickness: 0.5,
                                      )),
                                  Text(
                                    "3. Image can be resize in the size available in the Drop Down menu. To save original image uncheck the box at the right side of the resize field.",
                                    style: TextStyle(
                                        fontFamily: "Montserrat",
                                        fontSize: screenSize.height * 0.019,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(
                                      height: screenSize.height * 0.0125,
                                      child: const Divider(
                                        color: Colors.grey,
                                        thickness: 0.5,
                                      )),
                                  Text(
                                    "4. To share the images follow below steps:-",
                                    style: TextStyle(
                                        fontFamily: "Montserrat",
                                        fontSize: screenSize.height * 0.019,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: screenSize.width * 0.0277,
                                        top: screenSize.height * 0.00625),
                                    child: Text(
                                      "4.1. Firstly pick the images you want to share with the help of Pick Image option.",
                                      style: TextStyle(
                                          fontFamily: "Montserrat",
                                          fontSize: screenSize.height * 0.019,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: screenSize.width * 0.0277,
                                        top: screenSize.height * 0.00625),
                                    child: Text(
                                      "4.2. After picking the desired image click on Share Images to see and share on all available options.",
                                      style: TextStyle(
                                          fontFamily: "Montserrat",
                                          fontSize: screenSize.height * 0.019,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  SizedBox(
                                      height: screenSize.height * 0.0125,
                                      child: const Divider(
                                        color: Colors.grey,
                                        thickness: 0.5,
                                      )),
                                  Text(
                                    "5. Default settings can be change in following steps.",
                                    style: TextStyle(
                                        fontFamily: "Montserrat",
                                        fontSize: screenSize.height * 0.019,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: screenSize.width * 0.0277,
                                        top: screenSize.height * 0.00625),
                                    child: Text(
                                      "5.1. If blank images issue occur, change the settings to save image individually. Use the button Save Image to save the image.",
                                      style: TextStyle(
                                          fontFamily: "Montserrat",
                                          fontSize: screenSize.height * 0.019,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: screenSize.width * 0.0277,
                                        top: screenSize.height * 0.00625),
                                    child: Text(
                                      "5.2. To save the GPS Location stamping check or uncheck the GPS Stamp checkbox",
                                      style: TextStyle(
                                          fontFamily: "Montserrat",
                                          fontSize: screenSize.height * 0.019,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: screenSize.width * 0.0277,
                                        top: screenSize.height * 0.00625),
                                    child: Text(
                                      "5.3. To save the Date-Time stamping check or uncheck the Date-Time Stamp checkbox",
                                      style: TextStyle(
                                          fontFamily: "Montserrat",
                                          fontSize: screenSize.height * 0.019,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: screenSize.width * 0.0277,
                                        top: screenSize.height * 0.00625),
                                    child: Text(
                                      "5.3. To save last used folder check or uncheck the Last Save Folder checkbox",
                                      style: TextStyle(
                                          fontFamily: "Montserrat",
                                          fontSize: screenSize.height * 0.019,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  SizedBox(
                                      height: screenSize.height * 0.0125,
                                      child: const Divider(
                                        color: Colors.grey,
                                        thickness: 0.5,
                                      )),
                                  Text(
                                    "6. All saved images can be accessed from following directory:-",
                                    style: TextStyle(
                                        fontFamily: "Montserrat",
                                        fontSize: screenSize.height * 0.019,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: screenSize.width * 0.0277,
                                        top: screenSize.height * 0.00625),
                                    child: Text(
                                      "6.1. With Vehicle Number: \n /storage/emulated/0/Pictures/VEHICLENUMBER",
                                      style: TextStyle(
                                          fontFamily: "Montserrat",
                                          fontSize: screenSize.height * 0.019,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: screenSize.width * 0.0277,
                                        top: screenSize.height * 0.00625),
                                    child: Text(
                                      "6.2. Without Vehicle Number: \n /storage/emulated/0/Pictures",
                                      style: TextStyle(
                                          fontFamily: "Montserrat",
                                          fontSize: screenSize.height * 0.019,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  SizedBox(
                                      height: screenSize.height * 0.0125,
                                      child: const Divider(
                                        color: Colors.grey,
                                        thickness: 0.5,
                                      )),
                                  Text(
                                    "7. Reviews and Feedbacks are welcome at \nsurveycamfeedback@gmail.com",
                                    style: TextStyle(
                                        fontFamily: "Montserrat",
                                        fontSize: screenSize.height * 0.019,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(
                                      height: screenSize.height * 0.0375,
                                      child: const Divider(
                                        color: Colors.grey,
                                        thickness: 0.5,
                                      )),
                                  const Text(
                                    "Thank you for using SurveyCam.",
                                    style: TextStyle(
                                        fontFamily: "Montserrat",
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(
                                      height: screenSize.height * 0.0125,
                                      child: const Divider(
                                        color: Colors.grey,
                                        thickness: 0.5,
                                      )),
                                ],
                              ),
                            ),
                          ),
                          actions: [
                            Ink(
                              decoration: const ShapeDecoration(
                                  shape: CircleBorder(
                                      side: BorderSide(
                                          color: Color(0xFF4C4F5E)))),
                              child: IconButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  icon: const Icon(Icons.close)),
                            ),
                          ],
                        );
                      });
                },
              ),
              widget.user.isAdmin
                  ? SpeedDialChild(
                      shape: const CircleBorder(),
                      child: const Icon(Icons.lock_person),
                      label: "User Info",
                      labelStyle: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: screenSize.height * 0.022,
                          fontWeight: FontWeight.w500),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  CodeGeneratorScreen(model: widget.user)),
                        );
                      },
                    )
                  : SpeedDialChild(
                      shape: const CircleBorder(),
                      child: const Icon(Icons.person),
                      label: "Profile",
                      labelStyle: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: screenSize.height * 0.022,
                          fontWeight: FontWeight.w500),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  ProfileScreen(model: widget.user)),
                        );
                      },
                    ),
            ],
          )),
      backgroundColor: Colors.blueGrey,
      body: Stack(children: [
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                height: screenSize.height * 0.05625,
              ),
              Container(
                decoration:
                    BoxDecoration(border: Border.all(color: Colors.white)),
                child: RepaintBoundary(
                  key: key,
                  child: Container(
                    // height: 150,
                    // width: 200,
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        if (_image != null)
                          Image.file(
                            File(_image!.path),
                            fit: BoxFit.contain,
                            // width: 300,
                            // height: 300,
                          ),
                        isDate == true
                            ? Positioned(
                                bottom: screenSize.height * 0.020,
                                right: screenSize.width * 0.055,
                                child: Text(
                                  formatTimestampToDateString(
                                      DateTime.now().millisecondsSinceEpoch),
                                  style: TextStyle(
                                      fontFamily: selectedFont,
                                      fontSize: size,
                                      color: currentColor,
                                      fontWeight: FontWeight.w400),
                                ),
                              )
                            : Container(),
                        isLocation == true &&
                                CheckLoginLogic.currentLocation != null
                            ? Positioned(
                                bottom: screenSize.height * 0.00375,
                                right: screenSize.width * 0.055,
                                child: Text(
                                  formatgps(),
                                  style: TextStyle(
                                      fontFamily: selectedFont,
                                      fontSize: size,
                                      color: currentColor,
                                      fontWeight: FontWeight.w400),
                                ),
                              )
                            : Container(),
                        isfolder == true
                            ? Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                      bottom: screenSize.height * 0.0185,
                                      left: screenSize.width * 0.055),
                                  child: isPlate == true
                                      ? Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 0, horizontal: 2),
                                          decoration:
                                              _txtVehicleNumber.text.isNotEmpty
                                                  ? BoxDecoration(
                                                      color: plateColor,
                                                      border: Border.all(
                                                          color: Colors.black))
                                                  : BoxDecoration(),
                                          child: Text(
                                            _txtVehicleNumber.text,
                                            style: TextStyle(
                                                fontFamily: selectedFont,
                                                fontSize: size,
                                                color: plateColor == Colors.white &&
                                                        plateName ==
                                                            "Non Transport"
                                                    ? Colors.black
                                                    : plateColor == Colors.yellow &&
                                                                plateName ==
                                                                    "Transport" ||
                                                            plateColor ==
                                                                    const Color(
                                                                        0xffffeb3b) &&
                                                                plateName ==
                                                                    "Transport"
                                                        ? Colors.black
                                                        : plateColor == Colors.yellow &&
                                                                    plateName ==
                                                                        "Temporary" ||
                                                                plateColor ==
                                                                        const Color(
                                                                            0xffffeb3b) &&
                                                                    plateName ==
                                                                        "Temporary"
                                                            ? Colors.red
                                                            : plateColor == Colors.red &&
                                                                        plateName ==
                                                                            "Trade" ||
                                                                    plateColor == Color(0xfff44336) &&
                                                                        plateName ==
                                                                            "Trade"
                                                                ? Colors.white
                                                                : plateColor == Colors.black &&
                                                                        plateName == "Rental"
                                                                    ? Colors.yellow
                                                                    : plateColor == Colors.green && plateName == "Electric" || plateColor == Color(0xff4caf50) && plateName == "Electric"
                                                                        ? Colors.white
                                                                        : plateColor == Colors.green && plateName == "Electric Transport" || plateColor == Color(0xff4caf50) && plateName == "Electric Transport"
                                                                            ? Colors.yellow
                                                                            : plateColor == Colors.blue && plateName == "Diplomat" || plateColor == Color(0xff2196f3) && plateName == "Diplomat"
                                                                                ? Colors.white
                                                                                : plateColor == Colors.grey.shade600 && plateName == "Defence" || plateColor == Color(0xff757575) && plateName == "Defence"
                                                                                    ? Colors.white
                                                                                    : Colors.black,
                                                fontWeight: FontWeight.w400),
                                          ),
                                        )
                                      : Text(
                                          _txtVehicleNumber.text,
                                          style: TextStyle(
                                              fontFamily: selectedFont,
                                              fontSize: size,
                                              color: currentColor,
                                              fontWeight: FontWeight.w400),
                                        ),
                                ),
                              )
                            : Container(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: screenSize.height * 0.27125,
          child: colorPalette(context),
        ),
        Positioned(bottom: screenSize.height * 0, child: bottomToolBar())
      ]),
    );
  }

  saveColor() async {
    String colorHex = currentColor.value.toRadixString(16).padLeft(8, '0');

    var prefs = await SharedPreferences.getInstance();
    prefs.setString("color", colorHex);
  }

  savePlateColor() async {
    String colorHex = plateColor.value.toRadixString(16).padLeft(8, '0');
    print(colorHex);
    var prefs = await SharedPreferences.getInstance();
    prefs.setString("plate_color", colorHex);
    prefs.setString("plate_name", plateName);
  }

  savePickedColor() async {
    String piccolorHex = pickerColor.value.toRadixString(16).padLeft(8, '0');
    var prefs = await SharedPreferences.getInstance();
    prefs.setString("pickcolor", piccolorHex);
  }

  save() {
    _captureImage().then((value) async {
      if (_image == null) {
        print("Image is null");
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text(
          'No Image was taken',
          style: TextStyle(fontFamily: 'Montserrat'),
        )));
      } else {
        var prefs = await SharedPreferences.getInstance();
        if (isGallery == false) {
          photoTaken = photoTaken + 1;
          print(photoTaken);
          prefs.setInt("photo_taken", photoTaken);
          print(photoTaken);
        } else {
          photoEdited = photoEdited + 1;
          prefs.setInt("photo_edited", photoEdited);
        }
        await Future.delayed(const Duration(milliseconds: 2500));
        if (isChecked == true) {
          // print("With Resize");
          captureAndSave();
          save();
          // _captureImage();
        } else {
          // print("without resize");
          captureAndSaveWithoutResize();
          save();
          // _captureImage();
        }
      }
    });
  }

  colorPalette(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return Container(
      height: screenSize.height * 0.0625,
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
          color: Colors.black,
          border: Border(
            top: BorderSide(color: Colors.white),
          )),
      child: Padding(
        padding: EdgeInsets.only(
            left: screenSize.width * 0.022, right: screenSize.width * 0.022),
        child: Row(
          children: [
            Row(
              children: [
                Text(
                  "Colors :",
                  style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: screenSize.height * 0.023,
                      color: Colors.white),
                ),
                SizedBox(
                  width: screenSize.height * 0.01,
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      backgroundColor: Colors.white,
                      title: const Text(
                        "Pick a Color!",
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                        ),
                      ),
                      content: SingleChildScrollView(
                        child: ColorPicker(
                          pickerColor: pickerColor,
                          onColorChanged: (value) {
                            setState(() {
                              pickerColor = value;
                            });
                          },
                          pickerAreaHeightPercent: 0.8,
                        ),
                      ),
                      actions: [
                        ElevatedButton(
                            onPressed: () async {
                              setState(() {
                                currentColor = pickerColor;
                              });
                              await saveColor();
                              await savePickedColor();
                              Navigator.of(context).pop();
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(2))),
                            child: Text(
                              "Done",
                              style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: screenSize.height * 0.022,
                                  color: Colors.white),
                            )),
                      ],
                    );
                  },
                );
              },
              child: Container(
                decoration: BoxDecoration(
                    color: Color(pickerColor.value),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white)),
                child: Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: screenSize.height * 0.003375,
                        horizontal: screenSize.width * 0.0075),
                    child: currentColor == Colors.white
                        ? const Icon(
                            Icons.colorize,
                            color: Colors.black,
                          )
                        : const Icon(
                            Icons.colorize,
                            color: Colors.white,
                          )),
              ),
            ),
            SizedBox(
              width: screenSize.width * 0.016,
            ),
            GestureDetector(
              onTap: () async {
                setState(() {
                  currentColor = pickerColor;
                });
                await saveColor();
              },
              child: Container(
                  height: screenSize.height * 0.035,
                  width: screenSize.width * 0.077,
                  decoration: BoxDecoration(
                      color: Color(pickerColor.value),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white)),
                  child: pickerColor == currentColor
                      ? const Icon(Icons.check, color: Colors.white)
                      : Container()),
            ),
            SizedBox(
              width: screenSize.width * 0.016,
            ),
            GestureDetector(
              onTap: () async {
                setState(() {
                  currentColor = Colors.white;
                });
                await saveColor();
              },
              child: Container(
                  height: screenSize.height * 0.035,
                  width: screenSize.width * 0.077,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white)),
                  child: currentColor == Colors.white
                      ? const Icon(Icons.check, color: Colors.black)
                      : Container()),
            ),
            SizedBox(
              width: screenSize.width * 0.016,
            ),
            GestureDetector(
              onTap: () async {
                setState(() {
                  currentColor = Colors.black;
                });
                await saveColor();
              },
              child: Container(
                  height: screenSize.height * 0.035,
                  width: screenSize.width * 0.077,
                  decoration: BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white)),
                  child: currentColor == Colors.black
                      ? const Icon(Icons.check, color: Colors.white)
                      : Container()),
            ),
            SizedBox(
              width: screenSize.width * 0.016,
            ),
            GestureDetector(
              onTap: () async {
                setState(() {
                  currentColor = Colors.red;
                });
                await saveColor();
              },
              child: Container(
                  height: screenSize.height * 0.035,
                  width: screenSize.width * 0.077,
                  decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white)),
                  child: currentColor == Colors.red ||
                          currentColor == const Color(0xfff44336)
                      ? const Icon(Icons.check, color: Colors.white)
                      : Container()),
            ),
            SizedBox(
              width: screenSize.width * 0.016,
            ),
            GestureDetector(
              onTap: () async {
                setState(() {
                  currentColor = Colors.orange;
                });
                await saveColor();
              },
              child: Container(
                  height: screenSize.height * 0.035,
                  width: screenSize.width * 0.077,
                  decoration: BoxDecoration(
                      color: Colors.orange,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white)),
                  child: currentColor == Colors.orange ||
                          currentColor == const Color(0xffff9800)
                      ? const Icon(Icons.check, color: Colors.white)
                      : Container()),
            ),
            SizedBox(
              width: screenSize.width * 0.016,
            ),
            GestureDetector(
              onTap: () async {
                setState(() {
                  currentColor = Colors.green;
                });
                await saveColor();
              },
              child: Container(
                  height: screenSize.height * 0.035,
                  width: screenSize.width * 0.077,
                  decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white)),
                  child: currentColor == Colors.green ||
                          currentColor == const Color(0xff4caf50)
                      ? const Icon(Icons.check, color: Colors.white)
                      : Container()),
            ),
            SizedBox(
              width: screenSize.width * 0.016,
            ),
            GestureDetector(
              onTap: () async {
                setState(() {
                  currentColor = Colors.blue;
                });
                await saveColor();
              },
              child: Container(
                  height: screenSize.height * 0.035,
                  width: screenSize.width * 0.077,
                  decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white)),
                  child: currentColor == Colors.blue ||
                          currentColor == const Color(0xff2196f3)
                      ? const Icon(Icons.check, color: Colors.white)
                      : Container()),
            ),
          ],
        ),
      ),
    );
  }

  Widget bottomToolBar() {
    Size screenSize = MediaQuery.of(context).size;
    return Container(
      decoration: const BoxDecoration(
          color: Colors.black,
          border: Border(
            top: BorderSide(color: Colors.white),
          )),
      width: MediaQuery.of(context).size.width,
      height: screenSize.height * 0.27125,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: screenSize.width * 0.611,
                child: Padding(
                  padding: EdgeInsets.only(
                      left: screenSize.width * 0.0416,
                      right: screenSize.width * 0.0277,
                      top: screenSize.height * 0.015),
                  child: TextField(
                    maxLines: 1,
                    minLines: 1,
                    style: const TextStyle(
                        fontFamily: 'Montserrat', color: Colors.white),
                    controller: _txtVehicleNumber,
                    onChanged: (value) async {
                      value = _txtVehicleNumber.text;
                      if (isName == true) {
                        var prefs = await SharedPreferences.getInstance();
                        prefs.setString("text", value);
                      }
                    },
                    textCapitalization: TextCapitalization.characters,
                    decoration: InputDecoration(
                      suffixIcon: Checkbox(
                        activeColor: Colors.blue,
                        side: const BorderSide(color: Colors.white),
                        value: isfolder,
                        onChanged: (value) async {
                          setState(() {
                            isfolder = value!;
                          });
                          var prefs = await SharedPreferences.getInstance();
                          prefs.setBool("folder", isfolder!);
                        },
                      ),
                      labelStyle: const TextStyle(
                        fontFamily: 'Montserrat',
                        color: Colors.white,
                      ),
                      labelText: "Vehicle Number",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.white,
                        ),
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: screenSize.height * 0.01,
              ),
              isPlate == true
                  ? Padding(
                      padding: EdgeInsets.only(
                        left: screenSize.width * 0.0416,
                        right: screenSize.width * 0.0277,
                      ),
                      child: Container(
                        width: screenSize.width * 0.535,
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.circular(6)),
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: screenSize.width * 0.025,
                              right: screenSize.width * 0.0277,
                              top: screenSize.height * 0.01,
                              bottom: screenSize.height * 0.01),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return PlateColor(
                                            color: plateColor,
                                            name: plateName,
                                            onChanged: (color, name) async {
                                              setState(() {
                                                plateColor = color;
                                                plateName = name;
                                              });
                                              print("hello");
                                              await savePlateColor();
                                              print("hellow");
                                            });
                                      });
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: plateColor,
                                      border: Border.all(color: Colors.white)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 3),
                                    child: Text(
                                      "Plate :",
                                      style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontSize: screenSize.height * 0.023,
                                        color: plateColor == Colors.white &&
                                                plateName == "Non Transport"
                                            ? Colors.black
                                            : plateColor == Colors.yellow &&
                                                        plateName ==
                                                            "Transport" ||
                                                    plateColor == const Color(0xffffeb3b) &&
                                                        plateName == "Transport"
                                                ? Colors.black
                                                : plateColor == Colors.yellow &&
                                                            plateName ==
                                                                "Temporary" ||
                                                        plateColor == const Color(0xffffeb3b) &&
                                                            plateName ==
                                                                "Temporary"
                                                    ? Colors.red
                                                    : plateColor == Colors.red &&
                                                                plateName ==
                                                                    "Trade" ||
                                                            plateColor == Color(0xfff44336) &&
                                                                plateName ==
                                                                    "Trade"
                                                        ? Colors.white
                                                        : plateColor == const Color.fromRGBO(0, 0, 0, 1) &&
                                                                plateName ==
                                                                    "Rental"
                                                            ? Colors.yellow
                                                            : plateColor == Colors.green &&
                                                                        plateName ==
                                                                            "Electric" ||
                                                                    plateColor == Color(0xff4caf50) &&
                                                                        plateName == "Electric"
                                                                ? Colors.white
                                                                : plateColor == Colors.green && plateName == "Electric Transport" || plateColor == Color(0xff4caf50) && plateName == "Electric Transport"
                                                                    ? Colors.yellow
                                                                    : plateColor == Colors.blue || plateColor == Color(0xff2196f3) && plateName == "Diplomat"
                                                                        ? Colors.white
                                                                        : plateColor == Colors.grey.shade600 || plateColor == Color(0xff757575) && plateName == "Defence"
                                                                            ? Colors.white
                                                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  setState(() {
                                    plateColor = Colors.white;
                                    plateName = "Non Transport";
                                  });
                                  await savePlateColor();
                                },
                                child: Container(
                                    height: screenSize.height * 0.035,
                                    width: screenSize.width * 0.077,
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        border:
                                            Border.all(color: Colors.white)),
                                    child: plateColor == Colors.white &&
                                            plateName == "Non Transport"
                                        ? const Icon(Icons.check,
                                            color: Colors.black)
                                        : Container()),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  setState(() {
                                    plateColor = Colors.green;
                                    plateName = "Electric";
                                  });
                                  await savePlateColor();
                                },
                                child: Container(
                                    height: screenSize.height * 0.035,
                                    width: screenSize.width * 0.077,
                                    decoration: BoxDecoration(
                                        color: Colors.green,
                                        shape: BoxShape.circle,
                                        border:
                                            Border.all(color: Colors.white)),
                                    child: plateColor == Colors.green &&
                                                plateName == "Electric" ||
                                            plateColor ==
                                                    const Color(0xff4caf50) &&
                                                plateName == "Electric"
                                        ? const Icon(Icons.check,
                                            color: Colors.white)
                                        : Container()),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  setState(() {
                                    plateColor = Colors.yellow;
                                    plateName = "Transport";
                                  });
                                  await savePlateColor();
                                },
                                child: Container(
                                    height: screenSize.height * 0.035,
                                    width: screenSize.width * 0.077,
                                    decoration: BoxDecoration(
                                        color: Colors.yellow,
                                        shape: BoxShape.circle,
                                        border:
                                            Border.all(color: Colors.white)),
                                    child: plateColor == Colors.yellow &&
                                                plateName == "Transport" ||
                                            plateColor ==
                                                    const Color(0xffffeb3b) &&
                                                plateName == "Transport"
                                        ? const Icon(Icons.check,
                                            color: Colors.black)
                                        : Container()),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : Container(),
              Padding(
                padding: EdgeInsets.only(
                    top: screenSize.height * 0.01,
                    left: screenSize.width * 0.04166),
                child: SizedBox(
                    width: screenSize.width * 0.5416,
                    child: DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        suffixIcon: Checkbox(
                          activeColor: Colors.blue,
                          side: const BorderSide(color: Colors.white),
                          value: isChecked,
                          onChanged: (value) async {
                            setState(() {
                              isChecked = value!;
                            });
                            var prefs = await SharedPreferences.getInstance();
                            prefs.setBool("resize", isChecked!);
                          },
                        ),
                        labelStyle: const TextStyle(
                          fontFamily: 'Montserrat',
                          color: Colors.white,
                        ),
                        labelText: "Resize",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        enabledBorder: const OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.white,
                          ),
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.white,
                          ),
                        ),
                      ),
                      dropdownColor: Colors.black,
                      onChanged: (value) async {
                        setState(() {
                          selectedResolution = value!;
                        });
                        var prefs = await SharedPreferences.getInstance();
                        prefs.setString("resolution", selectedResolution);
                      },
                      value: selectedResolution,
                      items: resizeList.map((e) {
                        return DropdownMenuItem<String>(
                            value: e,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: screenSize.width * 0.0138),
                              child: Text(
                                e,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'Montserrat'),
                              ),
                            ));
                      }).toList(),
                    )),
              ),
            ],
          ),
          isSeparate == false
              ? Padding(
                  padding: EdgeInsets.only(top: screenSize.height * 0.04375),
                  child: SizedBox(
                    height: screenSize.height * 0.1125,
                    child: ElevatedButton(
                        onPressed: () {
                          save();
                        },
                        style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                                horizontal: screenSize.width * 0.04),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                            backgroundColor: Colors.green,
                            elevation: 5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: screenSize.height * 0.0125,
                                ),
                                isGallery == false
                                    ? const Icon(
                                        Icons.camera,
                                        color: Colors.white,
                                      )
                                    : const Icon(
                                        Icons.image_search,
                                        color: Colors.white,
                                      ),
                                SizedBox(
                                  height: screenSize.height * 0.01875,
                                ),
                                const Icon(Icons.save_alt, color: Colors.white),
                              ],
                            ),
                            Padding(
                                padding: EdgeInsets.only(
                                    left: screenSize.width * 0.02,
                                    top: screenSize.height * 0.0125,
                                    bottom: screenSize.height * 0.00625),
                                child: isGallery == false
                                    ? Text('Capture\nand\nSave',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontSize:
                                                screenSize.height * 0.0225,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white))
                                    : Text('Pick\nand\nSave',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontSize:
                                                screenSize.height * 0.0225,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white))),
                          ],
                        )),
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                          left: screenSize.width * 0.00833,
                          top: screenSize.height * 0.01),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          _captureImage().then((value) async {
                            if (_image == null) {
                              print("Image is null");
                              ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('No Image was taken')));
                            } else {
                              var prefs = await SharedPreferences.getInstance();
                              if (isGallery == false) {
                                setState(() {
                                  photoTaken = photoTaken + 1;
                                });

                                prefs.setInt("photo_taken", photoTaken);
                              } else {
                                setState(() {
                                  photoEdited = photoEdited + 1;
                                });
                                prefs.setInt("photo_edited", photoEdited);
                              }
                            }
                          });
                        },
                        style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                            padding: EdgeInsets.symmetric(
                                horizontal: screenSize.width * 0.04),
                            backgroundColor: Colors.green,
                            elevation: 5),
                        icon: isGallery == false
                            ? const Icon(Icons.camera, color: Colors.white)
                            : const Icon(Icons.image_search,
                                color: Colors.white),
                        label: Padding(
                            padding: EdgeInsets.only(
                                top: screenSize.height * 0.00625,
                                bottom: screenSize.height * 0.00625),
                            child: isGallery == false
                                ? Text('Capture\nImage',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontSize: screenSize.height * 0.02125,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white))
                                : Text('Pick\nImage',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontSize: screenSize.height * 0.02125,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white))),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        left: screenSize.width * 0.00833,
                        top: screenSize.height * 0.01,
                      ),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          if (isChecked == true) {
                            // print("With Resize");
                            captureAndSave();
                            // _captureImage();
                          } else {
                            // print("without resize");
                            captureAndSaveWithoutResize();
                            // _captureImage();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                            padding: EdgeInsets.symmetric(
                                horizontal: screenSize.width * 0.04),
                            backgroundColor: Colors.green,
                            elevation: 5),
                        icon: const Icon(Icons.save_alt, color: Colors.white),
                        label: Padding(
                          padding: EdgeInsets.only(
                              top: screenSize.height * 0.00625,
                              bottom: screenSize.height * 0.00625,
                              right: screenSize.width * 0.023),
                          child: Text('Save\nImage',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: screenSize.height * 0.02125,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white)),
                        ),
                      ),
                    )
                  ],
                )
        ],
      ),
    );
  }

  Future<void> _pickImages() async {
    final ImagePicker _picker = ImagePicker();
    List<XFile>? images = await _picker.pickMultiImage();
    if (images.isNotEmpty) {
      setState(() {
        _selectedImages = images;
      });
    }
  }

  Future<void> _shareImages() async {
    if (_selectedImages == null || _selectedImages!.isEmpty) {
      // Show an error or a message indicating that no images are selected
      return;
    }

    // Use XFile list directly since _selectedImages is already List<XFile>
    const String text = 'Check out these images!';

    // Share images using the updated API
    await Share.shareXFiles(
      _selectedImages!,
      text: text,
    );
  }

  Future<void> captureAndSave() async {
    print("yahn tk aa rha");
    try {
      RenderRepaintBoundary boundary =
          key.currentContext!.findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List uint8List = byteData!.buffer.asUint8List();

      // Get the documents directory
      // Directory documentsDirectory = await getApplicationDocumentsDirectory();

      // Create a specific directory (e.g., "MyImages") within the documents directory
      // String directoryPath = '${documentsDirectory.path}/MyImages';
      String folderName = _txtVehicleNumber.text;
      String directoryPath = '/storage/emulated/0/Pictures';

      if (folderName.isNotEmpty) {
        directoryPath += '/$folderName';
      }
      Directory directory = Directory(directoryPath);
      if (!await directory.exists()) {
        print('Creating directory: $directoryPath');
        await directory.create(recursive: true);
      } else {
        // print("exisy");
      }

      // Save the image to the specific directory as PNG
      String originalFilePath = '$directoryPath/image.png';
      // await File(originalFilePath).writeAsBytes(uint8List);

      print('Image saved to: $originalFilePath');

      // Resize the image
      // yahan se
      print("resize ke pahle");
      File resizedImageFile = await _resizeImage(uint8List, originalFilePath);
      print("resize");
      print(isFirestore);

      // Save the resized image to the specific directory as JPG
      // String resizedFilePath = '$directoryPath/image.jpg';
      // await File(resizedFilePath)
      //     .writeAsBytes(await resizedImageFile.readAsBytes());

      // print('Image saved to: $resizedFilePath');

      // Save the image to the gallery
      // await GallerySaver.saveImage(resizedImageFile,
      //     albumName: _txtVehicleNumber.text);

      // String fileName = 'IMG-YYYYMMDD-HHMMSS'+Timestamp.now().toDate().minute.toString() + '.jpg';
      String fileName =
          'IMG-${Timestamp.now().toDate().year}${Timestamp.now().toDate().month.toString().padLeft(2, "0")}${Timestamp.now().toDate().day.toString().padLeft(2, "0")}-${Timestamp.now().toDate().hour.toString().padLeft(2, "0")}${Timestamp.now().toDate().minute.toString().padLeft(2, "0")}${Timestamp.now().toDate().second.toString().padLeft(2, "0")}.jpg';

      if (isFirestore == true) {
        if (_txtVehicleNumber.text.isNotEmpty) {
          await uploadFileResize(widget.user.userPhone, resizedImageFile,
              _txtVehicleNumber.text, fileName);
        } else {
          await uploadFileResize(
              widget.user.userPhone, resizedImageFile, "Pictures", fileName);
        }
      }
      String galleryPath = '/storage/emulated/0/Pictures/';

      String galleryFilePath = '$galleryPath$fileName';
      await resizedImageFile.copy(galleryFilePath);

      // Save the image to the gallery

await Gal.putImage(
  galleryFilePath,
  album: _txtVehicleNumber.text,
);

      // Cleanup: Delete the original file
      // print(galleryFilePath);
      // print(originalFilePath + "ss");
      if (_txtVehicleNumber.text.isEmpty) {
        await _deleteFile(
            "${galleryFilePath.substring(0, galleryFilePath.length - 4)} (1).jpg");
      } else {
        await _deleteFile(galleryFilePath);
      }
      await _deleteFile(originalFilePath);
      await _deleteFile(resizedImageFile.path);

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Image saved to gallery')));
      // save();
      var prefs = await SharedPreferences.getInstance();
      if (isGallery == false) {
        setState(() {
          takenSave = takenSave + 1;
        });

        prefs.setInt("taken_save", takenSave);
      } else {
        setState(() {
          editedSave = editedSave + 1;
        });
        prefs.setInt("edited_save", editedSave);
      }
    } catch (e) {
      print('Error saving image: $e');
    }
  }

  Future<void> captureAndSaveWithoutResize() async {
    try {
      RenderRepaintBoundary boundary =
          key.currentContext!.findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List uint8List = byteData!.buffer.asUint8List();

      String folderName = _txtVehicleNumber.text;
      String directoryPath = '/storage/emulated/0/Pictures';

      if (folderName.isNotEmpty) {
        directoryPath += '/$folderName';
      }
      Directory directory = Directory(directoryPath);
      if (!await directory.exists()) {
        print('Creating directory: $directoryPath');
        await directory.create(recursive: true);
      } else {
        // print("exisy");
      }

      // Save the image to the specific directory as PNG
      String originalFilePath = '$directoryPath/image.png';
      await File(originalFilePath).writeAsBytes(uint8List);

      print('Image saved to: $originalFilePath');

      // Save the image to the gallery
      String fileName =
          'IMG-${Timestamp.now().toDate().year}${Timestamp.now().toDate().month.toString().padLeft(2, "0")}${Timestamp.now().toDate().day.toString().padLeft(2, "0")}-${Timestamp.now().toDate().hour.toString().padLeft(2, "0")}${Timestamp.now().toDate().minute.toString().padLeft(2, "0")}${Timestamp.now().toDate().second.toString().padLeft(2, "0")}.jpg';

      if (isFirestore == true) {
        if (_txtVehicleNumber.text.isNotEmpty) {
          await uploadFile(widget.user.userPhone, uint8List,
              _txtVehicleNumber.text, fileName);
        } else {
          await uploadFile(
              widget.user.userPhone, uint8List, "Pictures", fileName);
        }
      }

      String galleryPath = '/storage/emulated/0/Pictures/';

      String galleryFilePath = '$galleryPath$fileName';
      await File(originalFilePath).copy(galleryFilePath);

      // Save the image to the gallery
await Gal.putImage(
  galleryFilePath,
  album: _txtVehicleNumber.text,
);

      // Cleanup: Delete the original file
      // print(galleryFilePath);
      // print(originalFilePath + "ss");
      if (_txtVehicleNumber.text.isEmpty) {
        await _deleteFile(
            "${galleryFilePath.substring(0, galleryFilePath.length - 4)} (1).jpg");
      } else {
        await _deleteFile(galleryFilePath);
      }
      await _deleteFile(originalFilePath);
      var prefs = await SharedPreferences.getInstance();
      if (isGallery == false) {
        setState(() {
          takenSave = takenSave + 1;
        });

        prefs.setInt("taken_save", takenSave);
      } else {
        setState(() {
          editedSave = editedSave + 1;
        });
        prefs.setInt("edited_save", editedSave);
      }
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
        'Image saved to gallery',
        style: TextStyle(fontFamily: "Montserrat"),
      )));
      // save();
    } catch (e) {
      print('Error saving image: $e');
    }
  }

  Future<void> uploadFileResize(
    String phone,
    File filePath,
    String foldername,
    String imagename,
  ) async {
    try {
      String date = DateTime.now().day.toString().padLeft(2, '0') +
          DateTime.now().month.toString().padLeft(2, '0') +
          DateTime.now().year.toString();

      print("haana");
      TaskSnapshot task = await FirebaseStorage.instance
          .ref()
          .child("$phone/$foldername/$date/$imagename")
          .putFile(filePath);
      print("naana");

      String url;
      url = await FirebaseStorage.instance
          .ref()
          .child("$phone/$foldername/$date/$imagename")
          .getDownloadURL();
      print("Downloaded");
      print(url);
      FirebaseFirestore.instance
          .collection("users")
          .doc(phone)
          .collection("photos")
          .doc("vehicle")
          .collection(foldername)
          .doc("date")
          .collection(date)
          .doc(imagename)
          .set({"image": url, "image_name": imagename}).then((value) =>
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Image Uploaded"))));
    } catch (e) {
      print("$e Hello");
    }
  }

  Future<void> uploadFile(
    String phone,
    Uint8List filePath,
    String foldername,
    String imagename,
  ) async {
    try {
      String date = DateTime.now().day.toString().padLeft(2, '0') +
          DateTime.now().month.toString().padLeft(2, '0') +
          DateTime.now().year.toString();

      print("haana");
      TaskSnapshot task = await FirebaseStorage.instance
          .ref()
          .child("$phone/$foldername/$date/$imagename")
          .putData(filePath);
      print("naana");

      String url;
      url = await FirebaseStorage.instance
          .ref()
          .child("$phone/$foldername/$date/$imagename")
          .getDownloadURL();
      print("Downloaded");
      print(url);
      FirebaseFirestore.instance
          .collection("users")
          .doc(phone)
          .collection("photos")
          .doc("vehicle")
          .collection(foldername)
          .doc("date")
          .collection(date)
          .doc(imagename)
          .set({"image": url, "image_name": imagename}).then((value) =>
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Image Uploaded"))));
    } catch (e) {
      print("$e Hello");
    }
  }

  Future<void> _deleteFile(String filePath) async {
    // print("incoming" + filePath);
    try {
      File file = File(filePath);
      if (await file.exists()) {
        // print('Deleting file: $filePath');
        await file.delete();
      }
    } catch (e) {
      // print('Error deleting file: $e');
    }
  }

  String formatTimestampToDateString(int timestamp) {
    // Convert timestamp to DateTime
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp);

    // Format the DateTime to the desired format
    String formattedDate = "${dateTime.day.toString().padLeft(2, '0')} "
        "${dateTime.month.toString().padLeft(2, '0')} "
        "${dateTime.year.toString()}  "
        "${dateTime.hour.toString().padLeft(2, '0')}:"
        "${dateTime.minute.toString().padLeft(2, '0')}:"
        "${dateTime.second.toString().padLeft(2, '0')}";

    return formattedDate;
  }

  String formatgps() {
    String formattedgps =
        "${CheckLoginLogic.currentLocation?.latitude.toString()}° N : "
        "${CheckLoginLogic.currentLocation?.longitude.toString()}° W";
    return formattedgps;
  }

  void getValue() async {
    var prefs = await SharedPreferences.getInstance();

    var getFolder = prefs.getBool("folder");
    var getResize = prefs.getBool("resize");
    var getResolution = prefs.getString("resolution");
    var getColor = prefs.getString("color");
    var getPicColor = prefs.getString("pickcolor");
    var getPlateColor = prefs.getString("plate_color");
    var getplatename = prefs.getString("plate_name");
    var getSeparate = prefs.getBool('separate');
    var getLocation = prefs.getBool('location');
    var getDate = prefs.getBool('date');
    var getname = prefs.getBool('name');
    var getfont = prefs.getString('font');
    var getBack = prefs.getBool('plate');
    var getGallery = prefs.getBool('gallery');
    var getFirestore = prefs.getBool('firestore');
    double getSize = prefs.getDouble('fontSize') ?? 12.0;

    String? getText = prefs.getString("text") ?? "";

    setState(() {
      isChecked = getResize ?? true;
      isfolder = getFolder ?? true;
      selectedResolution = getResolution ?? "800*600";
      selectedFont = getfont ?? "Default";
      plateName = getplatename ?? "Non Transport";
      size = getSize;
      if (getColor != null) {
        setState(() {
          currentColor = Color(int.parse(getColor, radix: 16));
        });
      } else {
        // Default color if not saved in preferences
        setState(() {
          currentColor = Colors.orange;
        });
      }
      if (getPicColor != null) {
        setState(() {
          pickerColor = Color(int.parse(getPicColor, radix: 16));
        });
      } else {
        setState(() {
          pickerColor = Colors.purple;
        });
      }
      if (getPlateColor != null) {
        setState(() {
          plateColor = Color(int.parse(getPlateColor, radix: 16));
        });
      } else {
        setState(() {
          plateColor = Colors.white;
        });
      }
      isSeparate = getSeparate ?? false;
      isLocation = getLocation ?? false;
      isDate = getDate ?? true;
      isName = getname ?? false;
      isPlate = getBack ?? false;
      isGallery = getGallery ?? false;
      isFirestore = getFirestore ?? false;
      setState(() {
        photoTaken = widget.user.photoTaken;
        photoEdited = widget.user.photoEdited;
        takenSave = widget.user.takenSave;
        editedSave = widget.user.editedSave;
      });

      if (isName == true) {
        _txtVehicleNumber.text = getText;
      }
    });
  }
}
