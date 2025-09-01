import 'package:flutter/material.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/attended_job/attended_job.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/attended_job/driver_profile.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/attended_job/vehicle_profile.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/bottom_bar/bottom_bar.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/complete_joib/compelet_job.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/create_shipment/shipment_create_first.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/create_shipment/shipment_create_third.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/forgot_password/forgot_password.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/home/home.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/intransits_job/intransits_job.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/loading_screen/loading_screen.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/loging_screen/loging_screen.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/vehicle_and_driver/driver_creation/driver_creation.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/vehicle_and_driver/profile_blacklist/profile_blacklist.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/vehicle_and_driver/vehicle_and_diver_action.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/pages/vehicle_and_driver/vehicle_creation/vehicle_creation.dart';

import 'features/okidoki_customer/presentaion/pages/create_shipment/save_shipment.dart';
import 'features/okidoki_customer/presentaion/pages/create_shipment/shipment_create_second.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();

  static void setLocale(BuildContext context, Locale newLocale){
    _MyAppState? state = context.findAncestorStateOfType<_MyAppState>();
    state?.setLocale(newLocale);
  }
}

class _MyAppState extends State<MyApp> {
  Locale? _locale;

  setLocale(Locale locale){
    setState(() {
      _locale = locale;
    });
  }
  @override
  void didChangeDependencies(){
    getLocale().then((locale) => setLocale(locale));
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: '/home',
          routes: {
            '/home': (context) => const HomeScreen(),
             '/logging': (context) => const LoginScreen(),
            '/loadingScreen': (context) => const LoadingScreen(),
           '/forgotPassword': (context) => const ForgotPassword(),
           '/bottomBar': (context) => const BottomBar(),
            '/attended': (context) => const AttendedJobs(),
            '/completeJob': (context) => const CompleteJob(),
            '/intransitsJob': (context) => const IntransitsJob(),
            '/driverProfile': (context) => const DriverProfile(),
            '/vehicleProfile': (context) => const VehicleProfile(),
            '/createShipmentFirst': (context) => const ShipmentCreateFirst(),
            '/createShipmentSecond': (context) => const ShipmentCreateSecond(),
            '/createShipmentThird': (context) => const ShipmentCreateThird(),
            '/saveShipment': (context) => const SaveShipment(),
            '/driverCreation': (context) => const DriverCreation(),
            '/vehicleCreation': (context) => const VehicleCreation(),
            '/vehicleAndDriverProfile': (context) => const VehicleAndDriverAction(),
            '/profileBlackList': (context) => const ProfileBlackList(),
          },
          locale: _locale,
         // builder: EasyLoading.init(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ));
  }
}