import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingDialog extends StatefulWidget {
  final ValueChanged<bool> onCheckbox1Changed;
  final ValueChanged<bool> onCheckbox2Changed;
  final ValueChanged<bool> onCheckbox3Changed;
  final ValueChanged<bool> onCheckbox4Changed;
  final ValueChanged<bool> onCheckbox5Changed;
  final ValueChanged<bool> onCheckbox6Changed;
  final ValueChanged<bool> onCheckbox7Changed;
  final ValueChanged<String> onFontChanged;
  final ValueChanged<double> onSizeChanged;

  const SettingDialog({
    required this.onCheckbox1Changed,
    required this.onCheckbox2Changed,
    required this.onCheckbox3Changed,
    required this.onCheckbox4Changed,
    required this.onCheckbox5Changed,
    required this.onCheckbox6Changed,
    required this.onCheckbox7Changed,
    required this.onFontChanged,
    required this.onSizeChanged,
  });

  @override
  _SettingDialogState createState() => _SettingDialogState();
}

class _SettingDialogState extends State<SettingDialog> {
  Map<String, bool> checkBoxStatus = {
    'isSeparate': false, // for saving image separately
    'isLocation': false, // for having location stamp
    'isDate': true, // for not having date time stamp
    'isName': false, // for saving folder value
    'isPlate': false,
    'isGallery': false,
    'isFirestore': false
  };
  List<String> fontFamilyList = [
    "Default",
    "Montserrat",
    "Oswald",
  ];

  String selectedFont = 'Default'; // Default value for dropdown
  final TextEditingController sizeController = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  void loadData() async {
    var prefs = await SharedPreferences.getInstance();
    var getSeparate = prefs.getBool('separate');
    var getLocation = prefs.getBool('location');
    var getDate = prefs.getBool('date');
    var getname = prefs.getBool('name');
    var getfont = prefs.getString('font');
    var getplate = prefs.getBool('plate');
    var getgallery = prefs.getBool('gallery');
    var getfirestore = prefs.getBool('firestore');
    var getSize = prefs.getString('size') ?? "12";
    setState(() {
      checkBoxStatus['isSeparate'] = getSeparate ?? false;
      checkBoxStatus['isLocation'] = getLocation ?? false;
      checkBoxStatus['isDate'] = getDate ?? true;
      checkBoxStatus['isName'] = getname ?? false;
      checkBoxStatus['isPlate'] = getplate ?? false;
      checkBoxStatus['isGallery'] = getgallery ?? false;
      checkBoxStatus['isFirestore'] = getfirestore ?? false;
      selectedFont = getfont ?? 'Default';
      sizeController.text = getSize;
    });
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return Scaffold(
      // contentPadding: EdgeInsets.only(
      //     // left: screenSize.width * 0.04,
      //     // right: screenSize.width * 0.04,
      //     // bottom: screenSize.height * 0.02),
      // titlePadding: EdgeInsets.only(
      //     bottom: screenSize.height * 0.02,
      //     top: screenSize.height * 0.03,
      //     left: screenSize.width * 0.045),
      appBar: AppBar(
        title: Text(
          'Settings',
          style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: screenSize.height * 0.025,
              fontWeight: FontWeight.bold),
        ),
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
          child: Form(
            key: _formkey,
            child: Padding(
              padding: EdgeInsets.only(
                  left: screenSize.width * 0.04,
                  right: screenSize.width * 0.04,
                  bottom: screenSize.height * 0.02),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                      height: screenSize.height * 0.0001,
                      child: const Divider(
                        color: Colors.grey,
                        thickness: 0.5,
                      )),
                  CheckboxListTile(
                    activeColor: Colors.blue,
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: screenSize.width * 0.01),
                    subtitle: Text(
                      "(Take and save image individually)",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    title: Text(
                      "Save Image Individually",
                      style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: screenSize.height * 0.01875,
                          fontWeight: FontWeight.w600),
                    ),
                    value: checkBoxStatus['isSeparate'],
                    onChanged: (value) async {
                      setState(() {
                        checkBoxStatus['isSeparate'] = value!;
                      });
                      widget.onCheckbox1Changed(value!);
                    },
                  ),
                  SizedBox(
                      height: screenSize.height * 0.01875,
                      child: const Divider(
                        color: Colors.grey,
                        thickness: 0.5,
                      )),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: screenSize.width * 0.01),
                    activeColor: Colors.blue,
                    subtitle: Text(
                      "(Access to Images from website)",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    title: Text(
                      "Sync Images to cloud",
                      style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: screenSize.height * 0.01875,
                          fontWeight: FontWeight.w600),
                    ),
                    value: checkBoxStatus['isFirestore'],
                    onChanged: (value) async {
                      setState(() {
                        checkBoxStatus['isFirestore'] = value!;
                      });
                      widget.onCheckbox7Changed(value!);
                    },
                  ),
                  SizedBox(
                      height: screenSize.height * 0.01875,
                      child: const Divider(
                        color: Colors.grey,
                        thickness: 0.5,
                      )),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: screenSize.width * 0.01),
                    activeColor: Colors.blue,
                    title: Text(
                      "GPS Location Stamp",
                      style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: screenSize.height * 0.01875,
                          fontWeight: FontWeight.w600),
                    ),
                    value: checkBoxStatus['isLocation'],
                    onChanged: (value) async {
                      setState(() {
                        checkBoxStatus['isLocation'] = value!;
                      });
                      widget.onCheckbox2Changed(value!);
                    },
                  ),
                  SizedBox(
                      height: screenSize.height * 0.01875,
                      child: const Divider(
                        color: Colors.grey,
                        thickness: 0.5,
                      )),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: screenSize.width * 0.01),
                    title: Text(
                      "DateTime Stamp",
                      style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: screenSize.height * 0.01875,
                          fontWeight: FontWeight.w600),
                    ),
                    activeColor: Colors.blue,
                    value: checkBoxStatus['isDate'],
                    onChanged: (value) async {
                      setState(() {
                        checkBoxStatus['isDate'] = value!;
                      });
                      // widget.onCheckboxChanged({'isDate': value!});
                      widget.onCheckbox3Changed(value!);
                    },
                  ),
                  SizedBox(
                      height: screenSize.height * 0.01875,
                      child: const Divider(
                        color: Colors.grey,
                        thickness: 0.5,
                      )),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: screenSize.width * 0.01),
                    title: Text(
                      "Vehicle Number Plate",
                      style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: screenSize.height * 0.01875,
                          fontWeight: FontWeight.w600),
                    ),
                    activeColor: Colors.blue,
                    value: checkBoxStatus['isPlate'],
                    onChanged: (value) async {
                      setState(() {
                        checkBoxStatus['isPlate'] = value!;
                      });
                      // widget.onCheckboxChanged({'isDate': value!});
                      widget.onCheckbox4Changed(value!);
                    },
                  ),
                  SizedBox(
                      height: screenSize.height * 0.01875,
                      child: const Divider(
                        color: Colors.grey,
                        thickness: 0.5,
                      )),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: screenSize.width * 0.01),
                    subtitle: Text(
                      "(Last used folder name will be stored)",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    title: Text(
                      "Save Vehicle Number",
                      style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: screenSize.height * 0.01875,
                          fontWeight: FontWeight.w600),
                    ),
                    activeColor: Colors.blue,
                    value: checkBoxStatus['isName'],
                    onChanged: (value) async {
                      setState(() {
                        checkBoxStatus['isName'] = value!;
                      });
                      widget.onCheckbox5Changed(value!);
                    },
                  ),
                  SizedBox(
                      height: screenSize.height * 0.01875,
                      child: const Divider(
                        color: Colors.grey,
                        thickness: 0.5,
                      )),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: screenSize.width * 0.01),
                    activeColor: Colors.blue,
                    title: Text(
                      "Take Image From Gallery",
                      style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: screenSize.height * 0.01875,
                          fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      "(When in use it is advice to check individual save image also)",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    value: checkBoxStatus['isGallery'],
                    onChanged: (value) async {
                      setState(() {
                        checkBoxStatus['isGallery'] = value!;
                      });
                      widget.onCheckbox6Changed(value!);
                    },
                  ),
                  SizedBox(
                      height: screenSize.height * 0.01875,
                      child: const Divider(
                        color: Colors.grey,
                        thickness: 0.5,
                      )),
                  ExpansionTile(
                    tilePadding: EdgeInsets.symmetric(
                        horizontal: screenSize.width * 0.01),
                    title: Text(
                      "Font And Size",
                      style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: screenSize.height * 0.01875,
                          fontWeight: FontWeight.w600),
                    ),
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            left: screenSize.width * 0.02,
                            right: screenSize.width * 0.02,
                            top: screenSize.height * 0.01),
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelStyle: TextStyle(
                                fontFamily: 'Montserrat',
                                color: Colors.black,
                                fontSize: screenSize.height * 0.022),
                            labelText: "Font Style",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.black),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.black),
                            ),
                          ),
                          onChanged: (value) async {
                            setState(() {
                              selectedFont = value!;
                            });
                            widget.onFontChanged(selectedFont);
                          },
                          value: selectedFont,
                          items: fontFamilyList.map((e) {
                            return DropdownMenuItem<String>(
                                value: e,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: screenSize.width * 0.0138),
                                  child: Text(
                                    e,
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: e,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ));
                          }).toList(),
                        ),
                      ),
                      SizedBox(
                        height: screenSize.height * 0.03,
                        width: screenSize.width * 0.65,
                        child: Divider(
                          color: Colors.grey,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: screenSize.height * 0.015,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                left: screenSize.width * 0.04,
                              ),
                              child: Text(
                                "Font Size :",
                                style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontSize: screenSize.height * 0.025,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                            SizedBox(
                              height: screenSize.height * 0.07,
                              width: screenSize.width * 0.305,
                              child: TextFormField(
                                validator: (value) {
                                  if (value!.isNotEmpty) {
                                    int size = int.parse(value);
                                    if (size > 20 || size <= 0) {
                                      return "Range 1-20";
                                    }
                                  }
                                  return null;
                                },
                                onChanged: (value) async {
                                  setState(() {
                                    value = sizeController.text;
                                  });
                                },
                                controller: sizeController,
                                keyboardType: TextInputType.number,
                                textCapitalization: TextCapitalization.words,
                                style: TextStyle(
                                  fontFamily: "Montserrat",
                                  fontSize: screenSize.height * 0.0225,
                                ),
                                decoration: InputDecoration(
                                  labelText: "Size",
                                  labelStyle: TextStyle(
                                    color: Colors.black,
                                    fontFamily: "Montserrat",
                                    fontSize: screenSize.height * 0.0255,
                                  ),
                                  enabledBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 2,
                                      color: Colors.black,
                                    ),
                                  ),
                                  focusedBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 2,
                                      color: Colors.black,
                                    ),
                                  ),
                                  errorBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 2,
                                      color: Colors.red,
                                    ),
                                  ),
                                  focusedErrorBorder: const OutlineInputBorder(
                                    borderSide:
                                        BorderSide(width: 2, color: Colors.red),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                      height: screenSize.height * 0.01875,
                      child: const Divider(
                        color: Colors.grey,
                        thickness: 0.5,
                      )),
                  ElevatedButton(
                    onPressed: () async {
                      if (_formkey.currentState?.validate() == true) {
                        Navigator.of(context).pop();
                        var prefs = await SharedPreferences.getInstance();
                        prefs.setBool(
                            'separate', checkBoxStatus['isSeparate']!);
                        prefs.setBool(
                            'location', checkBoxStatus['isLocation']!);
                        prefs.setBool('date', checkBoxStatus['isDate']!);
                        prefs.setBool('name', checkBoxStatus['isName']!);
                        prefs.setBool('plate', checkBoxStatus['isPlate']!);
                        prefs.setBool('gallery', checkBoxStatus['isGallery']!);
                        prefs.setBool(
                            'firestore', checkBoxStatus['isFirestore']!);
                        prefs.setString("font", selectedFont);
                        prefs.setString("size", sizeController.text);
                        double fontSize =
                            double.tryParse(sizeController.text) ?? 12.0;
                        widget.onSizeChanged(fontSize);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5)),
                        backgroundColor: Colors.blue,
                        elevation: 5),
                    child: Padding(
                      padding: EdgeInsets.only(
                          top: screenSize.height * 0.00625,
                          bottom: screenSize.height * 0.00625),
                      child: Text('Save',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: screenSize.height * 0.0225,
                              fontWeight: FontWeight.w500,
                              color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
