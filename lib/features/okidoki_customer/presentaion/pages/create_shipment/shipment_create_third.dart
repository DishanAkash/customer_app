
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/utils/button.dart';

class ShipmentCreateThird extends StatefulWidget {
  const ShipmentCreateThird({super.key});

  @override
  State<ShipmentCreateThird> createState() => _ShipmentCreateThirdState();
}

class _ShipmentCreateThirdState extends State<ShipmentCreateThird> {
  TextEditingController dateInputPickIn = TextEditingController();
  TextEditingController dateInputPickOut = TextEditingController();
  TextEditingController dateInputDeliveryIn = TextEditingController();
  TextEditingController dateInputDeliveryOut = TextEditingController();

  @override
  void initState() {
    dateInputPickIn.text = "";
    dateInputPickOut.text = "";
    dateInputDeliveryIn.text="";
    dateInputDeliveryOut.text="";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: <Color>[white, appbarGradient])),
          ),
          title: Text(
            translation(context).create_shipment,
            style: GoogleFonts.raleway(
              textStyle: TextStyle(
                  color: black,
                  fontSize: 18,
                  letterSpacing: 0.5,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Stack(
            children: [
              Container(
                height: height,
                width: width,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      white,
                      lowGray.withOpacity(0.35),
                    ],
                    begin: FractionalOffset.topCenter,
                    end: FractionalOffset.bottomCenter,
                    stops: const [0.1, 1],
                    tileMode: TileMode.clamp,
                  ),
                ),
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      translation(context).location_details,
                      style: GoogleFonts.raleway(
                        textStyle: TextStyle(
                          color: grey,
                          //  fontSize: 38,
                          // fontWeight: FontWeight.w700,
                          // letterSpacing: 0.5 ,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).pick_lo,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: black,
                              //  fontSize: 38,
                              // fontWeight: FontWeight.w700,
                              // letterSpacing: 0.5 ,
                            ),
                          ),
                        ),
                        Container(
                          height: height / 14.5,
                          margin: const EdgeInsets.symmetric(
                            vertical: 5,
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 2,
                            horizontal: 10,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: borderColor),
                            borderRadius: BorderRadius.circular(10),
                            color: white,
                          ),
                          child: DropdownSearch<String>(
                            popupProps: const PopupProps.menu(
                                showSelectedItems: true, showSearchBox: true),
                            items: const [
                              "Brazil",
                              "Italia ",
                              "Tunisia",
                              'Canada'
                            ],
                            dropdownDecoratorProps:
                                const DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                hintText: "Select PickUp Location",
                                border: InputBorder.none,
                              ),
                            ),
                            onChanged: print,
                            // selectedItem:
                            //     "Brazil",
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).pick_in,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: black,
                              //  fontSize: 38,
                              // fontWeight: FontWeight.w700,
                              // letterSpacing: 0.5 ,
                            ),
                          ),
                        ),
                        Container(
                          height: height / 14.5,
                          margin: const EdgeInsets.symmetric(
                            vertical: 5,
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 2,
                            horizontal: 10,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: borderColor),
                            borderRadius: BorderRadius.circular(10),
                            color: white,
                          ),
                          child: Center(
                            child: TextFormField(
                              controller: dateInputPickIn,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 8.5),
                                hintText: translation(context).enter_date,
                                border: InputBorder.none,
                              ),
                              readOnly: true,
                              onTap: () async {
                                DateTime? pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(1950),
                                  lastDate: DateTime(2100),
                                );
                                if (pickedDate != null) {
                                  TimeOfDay? pickedTime = await showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay.now(),
                                  );
                                  if (pickedTime != null) {
                                    DateTime selectedDateTime = DateTime(
                                      pickedDate.year,
                                      pickedDate.month,
                                      pickedDate.day,
                                      pickedTime.hour,
                                      pickedTime.minute,
                                    );

                                    String formattedDateTime =
                                        DateFormat('yyyy-MM-dd hh:mm aaa')
                                            .format(selectedDateTime);

                                    setState(() {
                                      dateInputPickIn.text = formattedDateTime;
                                    });
                                  }
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).pick_out,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: black,
                              //  fontSize: 38,
                              // fontWeight: FontWeight.w700,
                              // letterSpacing: 0.5 ,
                            ),
                          ),
                        ),
                        Container(
                          height: height / 14.5,
                          margin: const EdgeInsets.symmetric(
                            vertical: 5,
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 2,
                            horizontal: 10,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: borderColor),
                            borderRadius: BorderRadius.circular(10),
                            color: white,
                          ),
                          child: Center(
                            child: TextFormField(
                              controller: dateInputPickOut,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 8.5),
                                hintText: translation(context).enter_date,
                                border: InputBorder.none,
                              ),
                              readOnly: true,
                              onTap: () async {
                                DateTime? pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(1950),
                                  lastDate: DateTime(2100),
                                );
                                if (pickedDate != null) {
                                  TimeOfDay? pickedTime = await showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay.now(),
                                  );
                                  if (pickedTime != null) {
                                    DateTime selectedDateTime = DateTime(
                                      pickedDate.year,
                                      pickedDate.month,
                                      pickedDate.day,
                                      pickedTime.hour,
                                      pickedTime.minute,
                                    );

                                    String formattedDateTime =
                                        DateFormat('yyyy-MM-dd hh:mm aaa')
                                            .format(selectedDateTime);

                                    setState(() {
                                      dateInputPickOut.text = formattedDateTime;
                                    });
                                  }
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).delivery_lo,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: black,
                              //  fontSize: 38,
                              // fontWeight: FontWeight.w700,
                              // letterSpacing: 0.5 ,
                            ),
                          ),
                        ),
                        Container(
                          height: height / 14.5,
                          margin: const EdgeInsets.symmetric(
                            vertical: 5,
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 2,
                            horizontal: 10,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: borderColor),
                            borderRadius: BorderRadius.circular(10),
                            color: white,
                          ),
                          child: DropdownSearch<String>(
                            popupProps: const PopupProps.menu(
                                showSelectedItems: true, showSearchBox: true),
                            items: const [
                              "Brazil",
                              "Italia ",
                              "Tunisia",
                              'Canada'
                            ],
                            dropdownDecoratorProps:
                                const DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                hintText: "Select Delivery Location",
                                border: InputBorder.none,
                              ),
                            ),
                            onChanged: print,
                            // selectedItem:
                            //     "Brazil",
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).delivery_in,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: black,
                              //  fontSize: 38,
                              // fontWeight: FontWeight.w700,
                              // letterSpacing: 0.5 ,
                            ),
                          ),
                        ),
                        Container(
                          height: height / 14.5,
                          margin: const EdgeInsets.symmetric(
                            vertical: 5,
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 2,
                            horizontal: 10,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: borderColor),
                            borderRadius: BorderRadius.circular(10),
                            color: white,
                          ),
                          child: Center(
                            child: TextFormField(
                              controller: dateInputDeliveryIn,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 8.5),
                                hintText: translation(context).enter_date,
                                border: InputBorder.none,
                              ),
                              readOnly: true,
                              onTap: () async {
                                DateTime? pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(1950),
                                  lastDate: DateTime(2100),
                                );
                                if (pickedDate != null) {
                                  TimeOfDay? pickedTime = await showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay.now(),
                                  );
                                  if (pickedTime != null) {
                                    DateTime selectedDateTime = DateTime(
                                      pickedDate.year,
                                      pickedDate.month,
                                      pickedDate.day,
                                      pickedTime.hour,
                                      pickedTime.minute,
                                    );

                                    String formattedDateTime =
                                        DateFormat('yyyy-MM-dd hh:mm aaa')
                                            .format(selectedDateTime);

                                    setState(() {
                                      dateInputDeliveryIn.text = formattedDateTime;
                                    });
                                  }
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).delivery_out,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: black,
                              //  fontSize: 38,
                              // fontWeight: FontWeight.w700,
                              // letterSpacing: 0.5 ,
                            ),
                          ),
                        ),
                        Container(
                          height: height / 14.5,
                          margin: const EdgeInsets.symmetric(
                            vertical: 5,
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 2,
                            horizontal: 10,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: borderColor),
                            borderRadius: BorderRadius.circular(10),
                            color: white,
                          ),
                          child: Center(
                            child: TextFormField(
                              controller: dateInputDeliveryOut,
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 8.5),
                                hintText: translation(context).enter_date,
                                border: InputBorder.none,
                              ),
                              readOnly: true,
                              onTap: () async {
                                DateTime? pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(1950),
                                  lastDate: DateTime(2100),
                                );
                                if (pickedDate != null) {
                                  TimeOfDay? pickedTime = await showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay.now(),
                                  );
                                  if (pickedTime != null) {
                                    DateTime selectedDateTime = DateTime(
                                      pickedDate.year,
                                      pickedDate.month,
                                      pickedDate.day,
                                      pickedTime.hour,
                                      pickedTime.minute,
                                    );

                                    String formattedDateTime =
                                        DateFormat('yyyy-MM-dd hh:mm aaa')
                                            .format(selectedDateTime);

                                    setState(() {
                                      dateInputDeliveryOut.text = formattedDateTime;
                                    });
                                  }
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Text(
                      translation(context).via_location,
                      style: GoogleFonts.raleway(
                        textStyle: TextStyle(
                          color: grey,
                          //  fontSize: 38,
                          // fontWeight: FontWeight.w700,
                          // letterSpacing: 0.5 ,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).location,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: black,
                              //  fontSize: 38,
                              // fontWeight: FontWeight.w700,
                              // letterSpacing: 0.5 ,
                            ),
                          ),
                        ),
                        DropdownSearch<String>.multiSelection(
                          items: const [
                            "Brazil",
                            "Italia (Disabled)",
                            "Tunisia",
                            'Canada'
                          ],
                          popupProps: const PopupPropsMultiSelection.menu(
                            showSelectedItems: true,
                          ),
                          dropdownDecoratorProps: const DropDownDecoratorProps(
                            dropdownSearchDecoration: InputDecoration(
                              hintText: "Select Location",
                              border: InputBorder.none,
                            ),
                          ),
                          onChanged: print,
                          // selectedItems: ["Brazil"],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      top: 20,
                    ),
                    child: submitButton(
                      tap: () {
                        Navigator.pushNamed(context, '/saveShipment');
                      },
                      text: translation(context).next,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
