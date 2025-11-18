import 'package:flutter/material.dart';

typedef PlateColorCallBack = Future<void> Function(Color color, String name);

class PlateColor extends StatefulWidget {
  final Color color;
  final String name;
  final PlateColorCallBack onChanged;
  const PlateColor(
      {super.key, required this.color, required this.name, required this.onChanged});

  @override
  State<PlateColor> createState() => _PlateColorState();
}

class _PlateColorState extends State<PlateColor> {
  Color current = Colors.white;
  String currentName = "Non Transport";

  @override
  void initState() {
    super.initState();
    current = widget.color;
    currentName = widget.name;
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return AlertDialog(
      title: Text(
        "Plate Color",
        textAlign: TextAlign.center,
        style: TextStyle(
            fontFamily: "Montserrat",
            fontSize: screenSize.height * 0.03,
            fontWeight: FontWeight.w500),
      ),
      content: Container(
        height: screenSize.height * 0.5,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "1. Non Transport\n   Vehicle",
                          style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: screenSize.height * 0.020,
                              fontWeight: FontWeight.w600),
                        ),
                        GestureDetector(
                          onTap: () async {
                            await widget.onChanged(Colors.white, "Non Transport");
                            setState(() {
                              current = Colors.white;
                              currentName = "Non Transport";
                            });
                          },
                          child: Container(
                            height: screenSize.height * 0.035,
                            width: screenSize.width * 0.077,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.rectangle,
                                border: Border.all(color: Colors.black)),
                            child: current == Colors.white &&
                                    currentName == "Non Transport"
                                ? const Icon(Icons.check, color: Colors.black)
                                : Center(
                                    child: Container(
                                      color: Colors.black,
                                      width: screenSize.width * 0.03,
                                      height: screenSize.height * 0.015,
                                      margin: EdgeInsets.all(2),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                        height: screenSize.height * 0.0125,
                        child: const Divider(
                          color: Colors.grey,
                          thickness: 0.5,
                        )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "2. Electric Vehicle",
                          style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: screenSize.height * 0.020,
                              fontWeight: FontWeight.w600),
                        ),
                        GestureDetector(
                          onTap: () async {
                            await widget.onChanged(Colors.green, "Electric");
                            setState(() {
                              current = Colors.green;
                              currentName = "Electric";
                            });
                          },
                          child: Container(
                            height: screenSize.height * 0.035,
                            width: screenSize.width * 0.077,
                            decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.rectangle,
                                border: Border.all(color: Colors.black)),
                            child: current == Colors.green &&
                                        currentName == "Electric" ||
                                    current == Color(0xff4caf50) &&
                                        currentName == "Electric"
                                ? const Icon(Icons.check, color: Colors.white)
                                : Center(
                                    child: Container(
                                      color: Colors.white,
                                      width: screenSize.width * 0.03,
                                      height: screenSize.height * 0.015,
                                      margin: EdgeInsets.all(2),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                        height: screenSize.height * 0.0125,
                        child: const Divider(
                          color: Colors.grey,
                          thickness: 0.5,
                        )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "3. Electric Transport\n    Vehicle",
                          style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: screenSize.height * 0.020,
                              fontWeight: FontWeight.w600),
                        ),
                        GestureDetector(
                          onTap: () async {
                            await widget.onChanged(Colors.green, "Electric Transport");
                            setState(() {
                              current = Colors.green;
                              currentName = "Electric Transport";
                            });
                          },
                          child: Container(
                            height: screenSize.height * 0.035,
                            width: screenSize.width * 0.077,
                            decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.rectangle,
                                border: Border.all(color: Colors.black)),
                            child: current == Colors.green &&
                                        currentName == "Electric Transport" ||
                                    current == Color(0xff4caf50) &&
                                        currentName == "Electric Transport"
                                ? const Icon(Icons.check, color: Colors.yellow)
                                : Center(
                                    child: Container(
                                      color: Colors.yellow,
                                      width: screenSize.width * 0.03,
                                      height: screenSize.height * 0.015,
                                      margin: EdgeInsets.all(2),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                        height: screenSize.height * 0.0125,
                        child: const Divider(
                          color: Colors.grey,
                          thickness: 0.5,
                        )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "4. Transport Vehicle",
                          style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: screenSize.height * 0.020,
                              fontWeight: FontWeight.w600),
                        ),
                        GestureDetector(
                          onTap: () async {
                            await widget.onChanged(Colors.yellow, "Transport");
                            setState(() {
                              current = Colors.yellow;
                              currentName = "Transport";
                            });
                          },
                          child: Container(
                            height: screenSize.height * 0.035,
                            width: screenSize.width * 0.077,
                            decoration: BoxDecoration(
                                color: Colors.yellow,
                                shape: BoxShape.rectangle,
                                border: Border.all(color: Colors.black)),
                            child: current == Colors.yellow &&
                                        currentName == "Transport" ||
                                    current == Color(0xffffeb3b) &&
                                        currentName == "Transport"
                                ? const Icon(Icons.check, color: Colors.black)
                                : Center(
                                    child: Container(
                                      color: Colors.black,
                                      width: screenSize.width * 0.03,
                                      height: screenSize.height * 0.015,
                                      margin: EdgeInsets.all(2),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                        height: screenSize.height * 0.0125,
                        child: const Divider(
                          color: Colors.grey,
                          thickness: 0.5,
                        )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "5. Temporary Vehicle",
                          style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: screenSize.height * 0.020,
                              fontWeight: FontWeight.w600),
                        ),
                        GestureDetector(
                          onTap: () async {
                            await widget.onChanged(Colors.yellow, "Temporary");
                            setState(() {
                              current = Colors.yellow;
                              currentName = "Temporary";
                            });
                          },
                          child: Container(
                            height: screenSize.height * 0.035,
                            width: screenSize.width * 0.077,
                            decoration: BoxDecoration(
                                color: Colors.yellow,
                                shape: BoxShape.rectangle,
                                border: Border.all(color: Colors.black)),
                            child: current == Colors.yellow &&
                                        currentName == "Temporary" ||
                                    current == Color(0xffffeb3b) &&
                                        currentName == "Temporary"
                                ? const Icon(Icons.check, color: Colors.red)
                                : Center(
                                    child: Container(
                                      color: Colors.red,
                                      width: screenSize.width * 0.03,
                                      height: screenSize.height * 0.015,
                                      margin: EdgeInsets.all(2),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                        height: screenSize.height * 0.0125,
                        child: const Divider(
                          color: Colors.grey,
                          thickness: 0.5,
                        )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "6. Rental Vehicle",
                          style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: screenSize.height * 0.020,
                              fontWeight: FontWeight.w600),
                        ),
                        GestureDetector(
                          onTap: () async {
                            await widget.onChanged(Colors.black, "Rental");
                            setState(() {
                              current = Colors.black;
                              currentName = "Rental";
                            });
                          },
                          child: Container(
                            height: screenSize.height * 0.035,
                            width: screenSize.width * 0.077,
                            decoration: BoxDecoration(
                                color: Colors.black,
                                shape: BoxShape.rectangle,
                                border: Border.all(color: Colors.black)),
                            child: current == Colors.black && currentName == "Rental"
                                ? const Icon(Icons.check, color: Colors.yellow)
                                : Center(
                                    child: Container(
                                      color: Colors.yellow,
                                      width: screenSize.width * 0.03,
                                      height: screenSize.height * 0.015,
                                      margin: EdgeInsets.all(2),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                        height: screenSize.height * 0.0125,
                        child: const Divider(
                          color: Colors.grey,
                          thickness: 0.5,
                        )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "7. Trade Vehicle",
                          style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: screenSize.height * 0.020,
                              fontWeight: FontWeight.w600),
                        ),
                        GestureDetector(
                          onTap: () async {
                            await widget.onChanged(Colors.red, "Trade");
                            setState(() {
                              current = Colors.red;
                              currentName = "Trade";
                            });
                          },
                          child: Container(
                            height: screenSize.height * 0.035,
                            width: screenSize.width * 0.077,
                            decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.rectangle,
                                border: Border.all(color: Colors.black)),
                            child: current == Colors.red && currentName == "Trade" ||
                                    current == Color(0xfff44336) &&
                                        currentName == "Trade"
                                ? const Icon(Icons.check, color: Colors.white)
                                : Center(
                                    child: Container(
                                      color: Colors.white,
                                      width: screenSize.width * 0.03,
                                      height: screenSize.height * 0.015,
                                      margin: EdgeInsets.all(2),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                        height: screenSize.height * 0.0125,
                        child: const Divider(
                          color: Colors.grey,
                          thickness: 0.5,
                        )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "8. Diplomat Vehicle",
                          style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: screenSize.height * 0.020,
                              fontWeight: FontWeight.w600),
                        ),
                        GestureDetector(
                          onTap: () async {
                            await widget.onChanged(Colors.blue, "Diplomat");
                            setState(() {
                              current = Colors.blue;
                              currentName = "Diplomat";
                            });
                          },
                          child: Container(
                            height: screenSize.height * 0.035,
                            width: screenSize.width * 0.077,
                            decoration: BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.rectangle,
                                border: Border.all(color: Colors.black)),
                            child: current == Colors.blue &&
                                        currentName == "Diplomat" ||
                                    current == Color(0xff2196f3) &&
                                        currentName == "Diplomat"
                                ? const Icon(Icons.check, color: Colors.white)
                                : Center(
                                    child: Container(
                                      color: Colors.white,
                                      width: screenSize.width * 0.03,
                                      height: screenSize.height * 0.015,
                                      margin: EdgeInsets.all(2),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                        height: screenSize.height * 0.0125,
                        child: const Divider(
                          color: Colors.grey,
                          thickness: 0.5,
                        )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "9. Ministry of\n   Defence Vehicle",
                          style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: screenSize.height * 0.020,
                              fontWeight: FontWeight.w600),
                        ),
                        GestureDetector(
                          onTap: () async {
                            await widget.onChanged(Colors.grey.shade600, "Defence");
                            setState(() {
                              current = Colors.grey.shade600;
                              currentName = "Defence";
                            });
                          },
                          child: Container(
                            height: screenSize.height * 0.035,
                            width: screenSize.width * 0.077,
                            decoration: BoxDecoration(
                                color: Colors.grey.shade600,
                                shape: BoxShape.rectangle,
                                border: Border.all(color: Colors.black)),
                            child: current == Colors.grey.shade600 &&
                                        currentName == "Defence" ||
                                    current == Color(0xff757575) &&
                                        currentName == "Defence"
                                ? const Icon(Icons.check, color: Colors.white)
                                : Center(
                                    child: Container(
                                      color: Colors.white,
                                      width: screenSize.width * 0.03,
                                      height: screenSize.height * 0.015,
                                      margin: EdgeInsets.all(2),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: screenSize.height * 0.02),
            // Close Button
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  elevation: 5,
                  padding: EdgeInsets.symmetric(
                    vertical: screenSize.height * 0.0015,
                    horizontal: screenSize.width * 0.1,
                  ),
                ),
                child: Text(
                  "Close",
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: screenSize.height * 0.022,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}