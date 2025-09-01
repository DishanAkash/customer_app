import 'package:flutter/material.dart';
import 'package:full_screen_image/full_screen_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';

class DriverProfile extends StatefulWidget {
  const DriverProfile({super.key});

  @override
  State<DriverProfile> createState() => _DriverProfileState();
}

class _DriverProfileState extends State<DriverProfile> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[white, appbarGradient])),
        ),
        title: Text(
          translation(context).d_profile_info,
          style: GoogleFonts.raleway(
            textStyle: TextStyle(
                color: black,
                fontSize: 18,
                letterSpacing: 0.5,
                fontWeight: FontWeight.bold),
          ),
        ),
      ),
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
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: FullScreenWidget(
                  disposeLevel: DisposeLevel.Medium,
                  child: Container(
                    height: 250,
                    //  width: width,
                    padding:
                    const EdgeInsets.all(
                        16.0),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 2,
                        color: lowGray,
                      ),
                      borderRadius:
                      const BorderRadius
                          .all(
                          Radius.circular(
                            13,
                          )),
                    ),
                    child:Center(
                      child: Image.asset(
                        'assets/images/user.jpg',
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

    );
  }
}

