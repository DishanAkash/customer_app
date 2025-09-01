import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/utils/button.dart';

class ShipmentCreateSecond extends StatefulWidget {
  const ShipmentCreateSecond({super.key});

  @override
  State<ShipmentCreateSecond> createState() => _ShipmentCreateSecondState();
}

class _ShipmentCreateSecondState extends State<ShipmentCreateSecond> {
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
                      translation(context).v_con_info,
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
                    padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).v_type,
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
                                hintText: "Select Vehicle Type",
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
                          translation(context).b_type,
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
                                hintText: "Select Booking Type",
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
                          translation(context).shipper_name,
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
                                hintText: "Select Shipper Name",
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
                          translation(context).cargo_type,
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
                                hintText: "Select Cargo Type",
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
                          translation(context).sales_person_name,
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
                                color: black,
                              ),
                            ),
                            //controller: _password,
                            decoration: InputDecoration(
                              contentPadding:
                              const EdgeInsets.symmetric(vertical: 8.5),
                              hintText: translation(context).sales_person_name,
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
                          translation(context).total_cbm,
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
                                color: black,
                              ),
                            ),
                            //controller: _password,
                            decoration: InputDecoration(
                              contentPadding:
                              const EdgeInsets.symmetric(vertical: 8.5),
                              hintText: translation(context).total_cbm,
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
                          translation(context).total_weight,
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
                                color: black,
                              ),
                            ),
                            //controller: _password,
                            decoration: InputDecoration(
                              contentPadding:
                              const EdgeInsets.symmetric(vertical: 8.5),
                              hintText: translation(context).total_weight,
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
                    padding:
                    const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      top: 20,
                    ),
                    child: submitButton(
                      tap: () {
                        Navigator.pushNamed(context, '/createShipmentThird');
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
