import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/utils/button.dart';

class VehicleCreation extends StatefulWidget {
  const VehicleCreation({super.key});

  @override
  State<VehicleCreation> createState() => _VehicleCreationState();
}

class _VehicleCreationState extends State<VehicleCreation> {
  TextEditingController dateInput = TextEditingController();

  @override
  void initState() {
    dateInput.text = ""; //set the initial value of text field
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
            translation(context).v_creation,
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
                      "Booking Information",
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
                    padding: const EdgeInsets.only(left: 20, right: 20,top: 10),
                    child:   Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).shipment_date,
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
                                  controller: dateInput,
                                  decoration: InputDecoration(
                                    contentPadding:
                                    const EdgeInsets.symmetric(vertical: 8.5),
                                    hintText: translation(context).enter_date,
                                    border: InputBorder.none,
                                    // prefixIcon: Icon(
                                    //   Icons.lock,
                                    //   color: lowGray,
                                    // ),
                                  ),
                                  readOnly: true,
                                  onTap: () async {
                                    DateTime? pickedDate = await showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(1950),
                                        lastDate: DateTime(2100));

                                    if (pickedDate != null) {
                                      print(pickedDate);
                                      String formattedDate =
                                      DateFormat('yyyy-MM-dd').format(pickedDate);
                                      print(formattedDate);
                                      setState(() {
                                        dateInput.text = formattedDate;
                                      });
                                    } else {}
                                  },
                                ))),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).customer_do,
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
                          child: TextFormField(
                            //   obscureText: passwordVisible,
                            style: GoogleFonts.raleway(
                              textStyle: TextStyle(
                                color: lightGrey,
                              ),
                            ),
                            //controller: _password,
                            decoration: InputDecoration(
                              contentPadding:
                              const EdgeInsets.symmetric(vertical: 8.5),
                              hintText: translation(context).enter_cu_do_no,
                              border: InputBorder.none,
                              // prefixIcon: Icon(
                              //   Icons.lock,
                              //   color: lowGray,
                              // ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).customer,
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
                          child: DropdownSearch<
                              String>(
                            popupProps: const PopupProps
                                .menu(
                                showSelectedItems: true,
                                showSearchBox: true),
                            items: const [
                              "Brazil",
                              "Italia ",
                              "Tunisia",
                              'Canada'
                            ],
                            dropdownDecoratorProps:
                            const DropDownDecoratorProps(
                              dropdownSearchDecoration:
                              InputDecoration(
                                hintText: "Select Customer",
                                border: InputBorder.none,
                              ),
                            ),
                            onChanged:
                            print,
                            // selectedItem:
                            //     "Brazil",
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).shipping_point,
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
                          child: DropdownSearch<
                              String>(
                            popupProps: const PopupProps
                                .menu(
                                showSelectedItems: true,
                                showSearchBox: true),
                            items: const [
                              "Brazil",
                              "Italia ",
                              "Tunisia",
                              'Canada'
                            ],
                            dropdownDecoratorProps:
                            const DropDownDecoratorProps(
                              dropdownSearchDecoration:
                              InputDecoration(
                                hintText: "Select Shipping Point",
                                border: InputBorder.none,
                              ),
                            ),
                            onChanged:
                            print,
                            // selectedItem:
                            //     "Brazil",
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      top: 20,
                    ),
                    child: submitButton(
                      tap: () {
                        Navigator.pushNamed(context, '/createShipmentSecond');
                      },
                      text:
                      translation(context)
                          .next,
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
