import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:flutter/material.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/history/history.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/home/home.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/setting/setting.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/shipment_flag/shipment_flag.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/vehicle_and_driver/vehicle_and_diver_action.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int _selectedIndex = 0;
  final screens = [
    const HomeScreen(),
    const ShipmentFlag(),
    const History(),
    const VehicleAndDriverAction(),
    const Setting(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: screens[_selectedIndex],
        bottomNavigationBar: BottomNavyBar(
          backgroundColor: lowGray,
          selectedIndex: _selectedIndex,
          // curve: ,
          //itemCornerRadius: 20,
          showElevation: true,
          // use this to remove appBar's elevation
          onItemSelected: (index) {
            setState(
              () {
                _selectedIndex = index;
              },
            );
          },
          items: [
            BottomNavyBarItem(
                icon: const Icon(Icons.home),
                title: Text(
                  translation(context).home,
                ),
                activeColor: lightRed,
                inactiveColor: grey),
            BottomNavyBarItem(
                icon: const Icon(Icons.flag),
                title: Text(
                  translation(context).flag,
                ),
                activeColor: lightRed,
                inactiveColor: grey),
            BottomNavyBarItem(
                icon: const Icon(Icons.restore),
                title: Text(
                  translation(context).history,
                ),
                activeColor: lightRed,
                inactiveColor: grey),
            BottomNavyBarItem(
                icon: const Icon(Icons.directions_car),
                title: Text(
                  translation(context).profile,
                ),
                activeColor: lightRed,
                inactiveColor: grey),
            BottomNavyBarItem(
                icon: const Icon(Icons.settings),
                title: Text(
                  translation(context).setting,
                ),
                activeColor: lightRed,
                inactiveColor: grey),
          ],
        ));
  }
}
