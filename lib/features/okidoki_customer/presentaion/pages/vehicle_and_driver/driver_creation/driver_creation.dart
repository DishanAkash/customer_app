import 'dart:convert';
import 'dart:io';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/utils/button.dart';

class DriverCreation extends StatefulWidget {
  const DriverCreation({super.key});

  @override
  State<DriverCreation> createState() => _DriverCreationState();
}

class _DriverCreationState extends State<DriverCreation> {
 // TextEditingController dateInput = TextEditingController();

  @override
  void initState() {
   // dateInput.text = ""; //set the initial value of text field
    super.initState();
  }
 XFile? _imageLicenseFront;
 XFile? _imageLicenseBack;
 XFile? _imageIdFront;
 XFile? _imageIdBack;
  XFile? _imagePoliceReport;


 // ImagePicker picker = ImagePicker();


 String pictureLicenseFront = '';
 String pictureLicenseBack = '';
 String pictureIdFront = '';
 String pictureIdBack = '';
  String picturePoliceReport = '';

  void _showPickerLicenseFront(context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Wrap(
              children: <Widget>[
                ListTile(
                    leading: const Icon(Icons.photo_library),
                    title: Text(translation(context)
                        .photo_library),
                    onTap: () {
                      _imgFromGalleryLicenseFront();
                      Navigator.of(context).pop();
                    }),
                ListTile(
                  leading: const Icon(Icons.photo_camera),
                  title:
                  Text(translation(context).camera),
                  onTap: () {
                    _imgFromCameraLicenseFront();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          );
        });
  }

  void _imgFromCameraLicenseFront() async {
    final picker = ImagePicker();
    XFile? image =
    await picker.pickImage(source: ImageSource.camera, imageQuality: 20);

    if (image != null) {
      setState(() {
        _imageLicenseFront = image;
      });

      // Read the image file as bytes
      List<int> bytes = await File(image.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);
     // print(base64Image);

      pictureLicenseFront = base64Image;
    }
  }

  void _imgFromGalleryLicenseFront() async {
    final picker = ImagePicker();
    XFile? image =
    await picker.pickImage(source: ImageSource.gallery, imageQuality: 20);

    if (image != null) {
      setState(() {
        _imageLicenseFront = image;
      });

      // Read the image file as bytes
      List<int> bytes = await File(image.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);
      //print(base64Image);

      pictureLicenseFront = base64Image;
    }
  }



  void _showPickerLicenseBack(context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Wrap(
              children: <Widget>[
                ListTile(
                    leading: const Icon(Icons.photo_library),
                    title: Text(translation(context)
                        .photo_library),
                    onTap: () {
                      _imgFromGalleryLicenseBack();
                      Navigator.of(context).pop();
                    }),
                ListTile(
                  leading: const Icon(Icons.photo_camera),
                  title:
                  Text(translation(context).camera),
                  onTap: () {
                    _imgFromCameraLicenseBack();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          );
        });
  }

  void _imgFromCameraLicenseBack() async {
    final picker = ImagePicker();
    XFile? image =
    await picker.pickImage(source: ImageSource.camera, imageQuality: 20);

    if (image != null) {
      setState(() {
        _imageLicenseBack = image;
      });

      // Read the image file as bytes
      List<int> bytes = await File(image.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);
      // print(base64Image);

      pictureLicenseBack = base64Image;
    }
  }

  void _imgFromGalleryLicenseBack() async {
    final picker = ImagePicker();
    XFile? image =
    await picker.pickImage(source: ImageSource.gallery, imageQuality: 20);

    if (image != null) {
      setState(() {
        _imageLicenseBack = image;
      });

      // Read the image file as bytes
      List<int> bytes = await File(image.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);

      pictureLicenseBack = base64Image;
    }
  }



  void _showPickerIdFront(context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Wrap(
              children: <Widget>[
                ListTile(
                    leading: const Icon(Icons.photo_library),
                    title: Text(translation(context)
                        .photo_library),
                    onTap: () {
                      _imgFromGalleryIdFront();
                      Navigator.of(context).pop();
                    }),
                ListTile(
                  leading: const Icon(Icons.photo_camera),
                  title:
                  Text(translation(context).camera),
                  onTap: () {
                    _imgFromCameraIdFront();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          );
        });
  }

  void _imgFromCameraIdFront() async {
    final picker = ImagePicker();
    XFile? image =
    await picker.pickImage(source: ImageSource.camera, imageQuality: 20);

    if (image != null) {
      setState(() {
        _imageIdFront = image;
      });

      // Read the image file as bytes
      List<int> bytes = await File(image.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);
      // print(base64Image);

      pictureIdFront = base64Image;
    }
  }

  _imgFromGalleryIdFront() async {
    final picker = ImagePicker();
    XFile? image =
    await picker.pickImage(source: ImageSource.gallery, imageQuality: 20);

    if (image != null) {
      setState(() {
        _imageIdFront = image;
      });

      // Read the image file as bytes
      List<int> bytes = await File(image.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);

      pictureIdFront = base64Image;
    }
  }


  void _showPickerIdBack(context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Wrap(
              children: <Widget>[
                ListTile(
                    leading: const Icon(Icons.photo_library),
                    title: Text(translation(context)
                        .photo_library),
                    onTap: () {
                      _imgFromGalleryIdBack();
                      Navigator.of(context).pop();
                    }),
                ListTile(
                  leading: const Icon(Icons.photo_camera),
                  title:
                  Text(translation(context).camera),
                  onTap: () {
                    _imgFromCameraIdBack();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          );
        });
  }

  void _imgFromCameraIdBack() async {
    final picker = ImagePicker();
    XFile? image =
    await picker.pickImage(source: ImageSource.camera, imageQuality: 20);

    if (image != null) {
      setState(() {
        _imageIdBack = image;
      });

      // Read the image file as bytes
      List<int> bytes = await File(image.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);
      // print(base64Image);

      pictureIdBack = base64Image;
    }
  }

  void _imgFromGalleryIdBack() async {
    final picker = ImagePicker();
    XFile? image =
    await picker.pickImage(source: ImageSource.gallery, imageQuality: 20);

    if (image != null) {
      setState(() {
        _imageIdBack = image;
      });

      // Read the image file as bytes
      List<int> bytes = await File(image.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);

      pictureIdBack = base64Image;
    }
  }


  void _showPickerPoliceReport(context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Wrap(
              children: <Widget>[
                ListTile(
                    leading: const Icon(Icons.photo_library),
                    title: Text(translation(context)
                        .photo_library),
                    onTap: () {
                      _imgFromGalleryPoliceReport();
                      Navigator.of(context).pop();
                    }),
                ListTile(
                  leading: const Icon(Icons.photo_camera),
                  title:
                  Text(translation(context).camera),
                  onTap: () {
                    _imgFromCameraPoliceReport();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          );
        });
  }

  void _imgFromCameraPoliceReport() async {
    final picker = ImagePicker();
    XFile? image =
    await picker.pickImage(source: ImageSource.camera, imageQuality: 20);

    if (image != null) {
      setState(() {
        _imagePoliceReport = image;
      });

      // Read the image file as bytes
      List<int> bytes = await File(image.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);
      // print(base64Image);

      picturePoliceReport = base64Image;
    }
  }

  void _imgFromGalleryPoliceReport() async {
    final picker = ImagePicker();
    XFile? image =
    await picker.pickImage(source: ImageSource.gallery, imageQuality: 20);

    if (image != null) {
      setState(() {
        _imagePoliceReport = image;
      });

      // Read the image file as bytes
      List<int> bytes = await File(image.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);

      picturePoliceReport = base64Image;
    }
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
            translation(context).d_creation,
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
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).transporter_name,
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
                              hintText: translation(context).enter_transporter_name,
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
                          translation(context).driver_name,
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
                              hintText: translation(context).enter_driver_name,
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
                          translation(context).driver_c_number,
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
                              hintText: translation(context).enter_driver_co_nu,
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
                          translation(context).driving_licence_num,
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
                              hintText: translation(context).enter_driving_li_number,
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
                  const SizedBox(height: 20,),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      translation(context).document_upload,
                      style: GoogleFonts.raleway(
                        textStyle: TextStyle(
                          color: black,
                          //  fontSize: 38,
                          // fontWeight: FontWeight.w700,
                          // letterSpacing: 0.5 ,
                        ),
                      ),
                    ),
                  ),
                  Row(
                 //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20, top: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translation(context).license_front_copy,
                              style: GoogleFonts.raleway(
                                textStyle: TextStyle(
                                  color: black,
                                  //  fontSize: 38,
                                  // fontWeight: FontWeight.w700,
                                  // letterSpacing: 0.5 ,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20,),
                            if (_imageLicenseFront != null) ...[
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _imageLicenseFront = null;
                                  });
                                },
                                child: const Padding(
                                  padding: EdgeInsets.only(left: 90, top: 20),
                                  // alignment: Alignment.topCenter,
                                  child: CircleAvatar(
                                    radius: 14.0,
                                    backgroundColor: Colors.grey,
                                    child: Icon(Icons.close, color: Colors.black),
                                  ),
                                ),
                              ),
                            ],
                            Container(
                              margin: const EdgeInsets.only(top: 1.0, right: 8.0),
                              decoration: BoxDecoration(
                                border: Border.all(),
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  _showPickerLicenseFront(context);
                                },
                                child: _imageLicenseFront == null
                                    ? const Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Image(
                                    image: AssetImage('assets/images/camera.png'),
                                    width: 70,
                                    height: 70,
                                  ),
                                )
                                    : Image.file(
                                  File(_imageLicenseFront!.path),
                                  width: 100,
                                  height: 100,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 40,),
                      Padding(
                        padding: const EdgeInsets.only(right: 20, top: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translation(context).license_back_copy,
                              style: GoogleFonts.raleway(
                                textStyle: TextStyle(
                                  color: black,
                                  //  fontSize: 38,
                                  // fontWeight: FontWeight.w700,
                                  // letterSpacing: 0.5 ,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20,),
                            if (_imageLicenseBack != null) ...[
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _imageLicenseBack = null;
                                  });
                                },
                                child: const Padding(
                                  padding: EdgeInsets.only(left: 90, top: 20),
                                  // alignment: Alignment.topCenter,
                                  child: CircleAvatar(
                                    radius: 14.0,
                                    backgroundColor: Colors.grey,
                                    child: Icon(Icons.close, color: Colors.black),
                                  ),
                                ),
                              ),
                            ],
                            Container(
                              margin: const EdgeInsets.only(top: 1.0, right: 8.0),
                              decoration: BoxDecoration(
                                border: Border.all(),
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  _showPickerLicenseBack(context);
                                },
                                child: _imageLicenseBack == null
                                    ? const Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Image(
                                    image: AssetImage('assets/images/camera.png'),
                                    width: 70,
                                    height: 70,
                                  ),
                                )
                                    : Image.file(
                                  File(_imageLicenseBack!.path),
                                  width: 100,
                                  height: 100,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                   // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translation(context).id_front_copy,
                              style: GoogleFonts.raleway(
                                textStyle: TextStyle(
                                  color: black,
                                  //  fontSize: 38,
                                  // fontWeight: FontWeight.w700,
                                  // letterSpacing: 0.5 ,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20,),
                            if (_imageIdFront != null) ...[
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _imageIdFront = null;
                                  });
                                },
                                child: const Padding(
                                  padding: EdgeInsets.only(left: 90, top: 20),
                                  // alignment: Alignment.topCenter,
                                  child: CircleAvatar(
                                    radius: 14.0,
                                    backgroundColor: Colors.grey,
                                    child: Icon(Icons.close, color: Colors.black),
                                  ),
                                ),
                              ),
                            ],
                            Container(
                              margin: const EdgeInsets.only(top: 1.0, right: 8.0),
                              decoration: BoxDecoration(
                                border: Border.all(),
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  _showPickerIdFront(context);
                                },
                                child: _imageIdFront == null
                                    ? const Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Image(
                                    image: AssetImage('assets/images/camera.png'),
                                    width: 70,
                                    height: 70,
                                  ),
                                )
                                    : Image.file(
                                  File(_imageIdFront!.path),
                                  width: 100,
                                  height: 100,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 40,),
                      Padding(
                        padding: const EdgeInsets.only( right: 20, top: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translation(context).id_back_copy,
                              style: GoogleFonts.raleway(
                                textStyle: TextStyle(
                                  color: black,
                                  //  fontSize: 38,
                                  // fontWeight: FontWeight.w700,
                                  // letterSpacing: 0.5 ,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20,),
                            if (_imageIdBack != null) ...[
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _imageIdBack = null;
                                  });
                                },
                                child: const Padding(
                                  padding: EdgeInsets.only(left: 90, top: 20),
                                  // alignment: Alignment.topCenter,
                                  child: CircleAvatar(
                                    radius: 14.0,
                                    backgroundColor: Colors.grey,
                                    child: Icon(Icons.close, color: Colors.black),
                                  ),
                                ),
                              ),
                            ],
                            Container(
                              margin: const EdgeInsets.only(top: 1.0, right: 8.0),
                              decoration: BoxDecoration(
                                border: Border.all(),
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  _showPickerIdBack(context);
                                },
                                child: _imageIdBack == null
                                    ? const Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Image(
                                    image: AssetImage('assets/images/camera.png'),
                                    width: 70,
                                    height: 70,
                                  ),
                                )
                                    : Image.file(
                                  File(_imageIdBack!.path),
                                  width: 100,
                                  height: 100,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translation(context).police_report,
                              style: GoogleFonts.raleway(
                                textStyle: TextStyle(
                                  color: black,
                                  //  fontSize: 38,
                                  // fontWeight: FontWeight.w700,
                                  // letterSpacing: 0.5 ,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20,),
                            if (_imagePoliceReport != null) ...[
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _imagePoliceReport = null;
                                  });
                                },
                                child: const Padding(
                                  padding: EdgeInsets.only(left: 90, top: 20),
                                  // alignment: Alignment.topCenter,
                                  child: CircleAvatar(
                                    radius: 14.0,
                                    backgroundColor: Colors.grey,
                                    child: Icon(Icons.close, color: Colors.black),
                                  ),
                                ),
                              ),
                            ],
                            Container(
                              margin: const EdgeInsets.only(top: 1.0, right: 8.0),
                              decoration: BoxDecoration(
                                border: Border.all(),
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  _showPickerPoliceReport(context);
                                },
                                child: _imagePoliceReport == null
                                    ? const Padding(
                                  padding: EdgeInsets.all(15),
                                  child: Image(
                                    image: AssetImage('assets/images/camera.png'),
                                    width: 70,
                                    height: 70,
                                  ),
                                )
                                    : Image.file(
                                  File(_imagePoliceReport!.path),
                                  width: 100,
                                  height: 100,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
                        Navigator.pushNamed(context, '/bottomBar');
                      },
                      text:
                      translation(context)
                          .create,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
