import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/vehicle_and_driver/profile_blacklist/driver.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/vehicle_and_driver/profile_blacklist/vehicle.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';

class ProfileBlackList extends StatefulWidget {
  const ProfileBlackList({super.key});

  @override
  State<ProfileBlackList> createState() => _ProfileBlackListState();
}

class _ProfileBlackListState extends State<ProfileBlackList> {
  final List<Widget> _tabs = [
    const Driver(),
    const Vehicle(),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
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
            translation(context).p_blacklist,
            style: GoogleFonts.raleway(
              textStyle: TextStyle(
                  color: black,
                  fontSize: 18,
                  letterSpacing: 0.5,
                  fontWeight: FontWeight.bold),
            ),
          ),
          bottom: TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.person),
                text: translation(context).driver,
              ),
              Tab(
                  icon: Icon(Icons.local_shipping),
                  text: translation(context).vehicle),
            ],
          ),
        ),
        body: TabBarView(
          children: _tabs,
        ),
      ),
    );
  }
}
