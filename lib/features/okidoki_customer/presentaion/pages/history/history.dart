import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/utils/button.dart';

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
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
        body: Stack(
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
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Align(
                alignment: Alignment.topCenter,
                child: Text(
                  translation(context).history_job,
                  style: GoogleFonts.raleway(
                    textStyle: TextStyle(
                      color: black,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.only(top: 40, left: 8, right: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        height: (height / 10) + 20,
                        width: width / 4.4,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Column(
                              children: [
                                const SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  //width: width / 4.9,
                                  height: height / 10,
                                  decoration: BoxDecoration(
                                    color: white,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: lowGray,
                                        blurRadius: 3,
                                        offset: const Offset(
                                            0, 1), // Shadow position
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        Text(
                                          "4",
                                          style: GoogleFonts.raleway(
                                            textStyle: TextStyle(
                                              color: darkBlue,
                                              fontSize: 18,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          translation(context).acknowledge,
                                          style: GoogleFonts.raleway(
                                            textStyle: TextStyle(
                                              color: lowGray,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 12,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Align(
                              alignment: Alignment.topCenter,
                              child: Container(
                                width: width / 10,
                                height: height / 18,
                                //  color: Colors.red,
                                decoration: BoxDecoration(
                                  color: lowGray,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.thumb_up_sharp,
                                    size: 24,
                                    color: lightRed,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                     //   Navigator.pushNamed(context, '/attended');
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: (height / 10) + 20,
                          width: width / 4.4,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Column(
                                children: [
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  Container(
                                    width: width / 4,
                                    height: height / 10,
                                    decoration: BoxDecoration(
                                      color: white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: lowGray,
                                          blurRadius: 3,
                                          offset: const Offset(
                                              0, 1), // Shadow position
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Text(
                                            "3",
                                            style: GoogleFonts.raleway(
                                              textStyle: TextStyle(
                                                color: darkBlue,
                                                fontSize: 18,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            translation(context).confirm,
                                            style: GoogleFonts.raleway(
                                              textStyle: TextStyle(
                                                color: lowGray,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                                // letterSpacing: 0.5,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Align(
                                alignment: Alignment.topCenter,
                                child: Container(
                                  width: width / 10,
                                  height: height / 18,
                                  //  color: Colors.red,
                                  decoration: BoxDecoration(
                                    color: lowGray,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.check_box,
                                      size: 24,
                                      color: lightRed,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/intransitsJob');
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: (height / 10) + 20,
                          width: width / 4.4,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Column(
                                children: [
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  Container(
                                    width: width / 5,
                                    height: height / 10,
                                    decoration: BoxDecoration(
                                      color: white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: lowGray,
                                          blurRadius: 3,
                                          offset: const Offset(
                                              0, 1), // Shadow position
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Text(
                                            "12",
                                            style: GoogleFonts.raleway(
                                              textStyle: TextStyle(
                                                color: darkBlue,
                                                fontSize: 18,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            translation(context).dispute,
                                            style: GoogleFonts.raleway(
                                              textStyle: TextStyle(
                                                color: lowGray,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                                //  letterSpacing: 0.5,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Align(
                                alignment: Alignment.topCenter,
                                child: Container(
                                  width: width / 10,
                                  height: height / 18,
                                  //  color: Colors.red,
                                  decoration: BoxDecoration(
                                    color: lowGray,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.shuffle,
                                      size: 24,
                                      color: lightRed,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/completeJob');
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: (height / 10) + 20,
                          width: width / 5,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Column(
                                children: [
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  Container(
                                    width: width / 5,
                                    height: height / 10,
                                    decoration: BoxDecoration(
                                      color: white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: lowGray,
                                          blurRadius: 3,
                                          offset: const Offset(
                                              0, 1), // Shadow position
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Text(
                                            "34",
                                            style: GoogleFonts.raleway(
                                              textStyle: TextStyle(
                                                color: darkBlue,
                                                fontSize: 18,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            translation(context).bill,
                                            style: GoogleFonts.raleway(
                                              textStyle: TextStyle(
                                                color: lowGray,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                                // letterSpacing: 0.5,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Align(
                                alignment: Alignment.topCenter,
                                child: Container(
                                  width: width / 10,
                                  height: height / 18,
                                  //  color: Colors.red,
                                  decoration: BoxDecoration(
                                    color: lowGray,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.payment,
                                      size: 24,
                                      color: lightRed,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 170),
              child: Column(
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 250,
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
                            ),
                            readOnly: true,
                            onTap: () async {
                              DateTimeRange? pickedDateRange =
                                  await showDateRangePicker(
                                context: context,
                                firstDate: DateTime(2023),
                                lastDate: DateTime(2100),
                              );

                              if (pickedDateRange != null) {
                                // print(pickedDateRange.start);
                                // print(pickedDateRange.end);

                                String formattedStartDate =
                                    DateFormat('yyyy-MM-dd')
                                        .format(pickedDateRange.start);
                                String formattedEndDate =
                                    DateFormat('yyyy-MM-dd')
                                        .format(pickedDateRange.end);

                                // print(formattedStartDate);
                                // print(formattedEndDate);

                                setState(() {
                                  dateInput.text =
                                      '$formattedStartDate to $formattedEndDate';
                                });
                              } else {
                                // Handle if no date range is selected
                              }
                            },
                          ),
                        ),
                      ),
                      customButton(
                        tap: () {
                          Navigator.pop(context);
                        },
                        text: translation(context).filter,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 260, left: 10, right: 10),
              child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (_, index) {
                    return Padding(
                        padding: const EdgeInsets.only(
                          left: 6,
                          right: 6,
                          top: 6,
                        ),
                        child: Card(
                            color: white,
                            elevation: 2,
                            child: ExpansionTile(
                                iconColor: grey,
                                collapsedIconColor: grey,
                                childrenPadding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 20),
                                expandedCrossAxisAlignment:
                                    CrossAxisAlignment.start,
                                title: Text(
                                  "S2023-001 - 2023/08/07",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 15,
                                      // fontWeight: FontWeight.w500,
                                       letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(top: 10),
                                        child: Align(
                                          alignment: Alignment.center,
                                          child: Column(
                                            children: [
                                              Text(
                                                'S2022-0001',
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20,
                                                    color: black),
                                              ),
                                              Text(
                                                'NINDA NURUL @ 2023-11-13 16:48:24',
                                                style: TextStyle(
                                                    //  fontWeight: FontWeight.bold,
                                                    fontSize: 12,
                                                    color: grey),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, top: 22),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.account_balance,
                                              size: 20,
                                              color: grey,
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Text(
                                              'PT EFL GLOBAL INDONESIA',
                                              style: GoogleFonts.raleway(
                                                textStyle: TextStyle(
                                                  color: grey,
                                                  //fontSize: 18,
                                                  fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 10),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.store,
                                              size: 20,
                                              color: grey,
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Text(
                                              'PT EFL GLOBAL INDONESIA',
                                              style: GoogleFonts.raleway(
                                                textStyle: TextStyle(
                                                  color: grey,
                                                  //fontSize: 18,
                                                  fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(left: 10,top: 8),
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.place,
                                                  size: 20,
                                                  color: grey,
                                                ),
                                                const SizedBox(
                                                  height: 40,
                                                ),
                                                Icon(
                                                  Icons.place_outlined,
                                                  size: 20,
                                                  color: grey,
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Tanjung Emas port',
                                                  style: GoogleFonts.raleway(
                                                    textStyle: TextStyle(
                                                      color: black,
                                                      fontSize: 15,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                                Text(
                                                  '@ 2023-01-01 10.00',
                                                  style: TextStyle(
                                                    color: grey,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 15,
                                                ),
                                                Text(
                                                  'PT Port Indonesia Sejahtera - Karanganyar',
                                                  style: GoogleFonts.raleway(
                                                    textStyle: TextStyle(
                                                      color: black,
                                                      fontSize: 15,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                                Text(
                                                  '@ 2023-01-01 3.00',
                                                  style: TextStyle(
                                                    color: grey,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, top: 12),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.local_shipping,
                                              size: 20,
                                              color: grey,
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Text(
                                              'TRAILER 40',
                                              style: GoogleFonts.raleway(
                                                textStyle: TextStyle(
                                                  color: grey,
                                                  //fontSize: 18,
                                                  fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              '| B 9276 TZ',
                                              style: GoogleFonts.roboto(
                                                textStyle: TextStyle(
                                                  color: grey,
                                                  //fontSize: 18,
                                                  // fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, top: 12),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.person,
                                              size: 20,
                                              color: grey,
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Text(
                                              'DADI ',
                                              style: GoogleFonts.raleway(
                                                textStyle: TextStyle(
                                                  color: grey,
                                                  //fontSize: 18,
                                                  fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              '| 89537092',
                                              style: GoogleFonts.roboto(
                                                textStyle: TextStyle(
                                                  color: grey,
                                                  //fontSize: 18,
                                                  // fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, top: 12,bottom: 10),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.access_time_outlined,
                                              size: 20,
                                              color: grey,
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Text(
                                              '0 Days',
                                              style: GoogleFonts.roboto(
                                                textStyle: TextStyle(
                                                  color: grey,
                                                  //fontSize: 18,
                                                  fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              '| 15 hours',
                                              style: GoogleFonts.roboto(
                                                textStyle: TextStyle(
                                                  color: grey,
                                                  //fontSize: 18,
                                                  // fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              '| 51 min',
                                              style: GoogleFonts.roboto(
                                                textStyle: TextStyle(
                                                  color: grey,
                                                  //fontSize: 18,
                                                  // fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  )
                                ])));
                  }),
            )
          ],
        ),
      ),
    );
  }
}
