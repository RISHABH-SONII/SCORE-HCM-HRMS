import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:score_hcm/network/location/location_controller.dart';
import 'package:score_hcm/routes/app_pages.dart';
import 'package:score_hcm/screens/log_in_screen/controller/time_controller.dart';
import 'package:score_hcm/secure_storage.dart';
import 'package:score_hcm/utils/appColors.dart';
import 'package:score_hcm/utils/app_extensions.dart';
import 'package:score_hcm/utils/appfonts.dart';
import 'package:score_hcm/widgets/custom_drawer.dart';
import '../controller/home_controller.dart';
import 'dart:convert';
import 'dart:typed_data';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final HomeController homeController =
      Get.put(HomeController(), permanent: true);
  final LocationController locationController = Get.put(LocationController());
  final TimeController timeController = Get.put(TimeController());

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeController.handleNavigationArguments();
    });
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.Purple,
        statusBarIconBrightness: Brightness.light,
      ),
      child: SafeArea(
        child: Scaffold(
          bottomNavigationBar: BottomAppBar(
            color: Colors.white,
            height: 100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildAttendanceCard("Attendance", 'assets/images/attend.png'),
                buildAttendanceCard(
                    "Celebrations", 'assets/images/celebration.png'),
                buildAttendanceCard("Task", 'assets/images/task.png'),
                buildAttendanceCard("Help Desk", 'assets/images/help.png'),
                buildAttendanceCard("AI Tool", 'assets/images/aitool.png'),
                buildAttendanceCard(
                    "All Moduled", 'assets/images/allmoduled.png'),
              ],
            ),
          ),
          // backgroundColor: Colors.white,
          key: _scaffoldKey,
          drawer: CustomDrawer(),
          body: Stack(children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        _scaffoldKey.currentState!.openDrawer();
                      },
                      child: Container(
                        width: 28.7,
                        height: 28.0,
                        //margin: const EdgeInsets.only(top: 24, left: 17),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xFF6540C3),
                              Color(0xFF3E30A2),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(
                            'assets/images/manu.png',
                            // Adjust the image's fit inside the container
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      padding: const EdgeInsets.only(
                          top: 12, left: 12, bottom: 12, right: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xff6540C3)),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Punch In : 00:20",
                                    style: TextStyle(fontSize: 13),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Obx(
                                    () => Text(
                                      "Punch Out : ${homeController.punchOutTime.value.isNotEmpty == true ? homeController.punchOutTime.value : 'N/A'}",
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "Punch Out : ${DateFormat('dd-MM-yyyy').format(DateTime.now())}",
                                    style: const TextStyle(fontSize: 13),
                                  )
                                ],
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Obx(
                                      () => Text(
                                          "Name : ${homeController.empName}"),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Obx(
                                      () => Text(
                                          "Emp Code : ${homeController.empCode}"),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    empProfileImage,
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    // Row(
                                    //   mainAxisAlignment: MainAxisAlignment.center,
                                    //   children: [
                                    //     GestureDetector(
                                    //       onTap: () async {
                                    //         await homeController
                                    //             .enrollPerson(context);
                                    //       },
                                    //       child: Image.asset(
                                    //         "assets/images/screener.png",
                                    //         width: 17,
                                    //       ),
                                    //     ),
                                    //     const SizedBox(
                                    //       width: 20,
                                    //     ),
                                    //     Image.asset(
                                    //       "assets/images/thum.png",
                                    //       width: 17,
                                    //     ),
                                    //   ],
                                    // ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 2.5, vertical: 0),
                                  height: 29.27,
                                  width: double.infinity,
                                  // Set the specified height
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF6540C3),
                                        Color(0xFF3E30A2)
                                      ], // Gradient colors
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Center(
                                    child: GestureDetector(
                                      onTap: () async {
                                        await homeController.punchOut();
                                      },
                                      child: const Text(
                                        "Punch Out",
                                        style: TextStyle(
                                            fontSize: 12, color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              5.kw,
                              Expanded(
                                child: Obx(
                                  () {
                                    return homeController.isAttendanceMode.value
                                        ? Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 2.5, vertical: 0),
                                            height: 29.27,
                                            width: double.infinity,
                                            // Set the specified height
                                            decoration: BoxDecoration(
                                              gradient: const LinearGradient(
                                                colors: [
                                                  Color(0xFF6540C3),
                                                  Color(0xFF3E30A2)
                                                ], // Gradient colors
                                                begin: Alignment.centerLeft,
                                                end: Alignment.centerRight,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                            child: Center(
                                              child: GestureDetector(
                                                onTap: () async {
                                                  if (homeController
                                                      .isFaceIdApplicable
                                                      .value) {
                                                    await homeController
                                                        .enrollPerson(context);
                                                  } else {
                                                    homeController
                                                        .markAttendance();
                                                  }
                                                },
                                                child: const Text(
                                                  "Mark Attendance",
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.white),
                                                ),
                                              ),
                                            ),
                                          )
                                        : const SizedBox.shrink();
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Image Banner
                    _buildImageBanner(),
                    const SizedBox(height: 20),

                    // Pending Task & Birthdays
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Pending Task Container
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0xff6540C3)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 4,
                                  spreadRadius: 2,
                                ),
                              ],
                              color: Colors.white,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFF6540C3),
                                        Color(0xFF3E30A2),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Pending Task',
                                      style: AppFonts.Inter.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            height: 5,
                                            width: 5,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(50),
                                                color: Colors.black),
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Text(
                                            'Explanation',
                                            style: AppFonts.Montserrat.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 13,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Padding(
                                        padding: EdgeInsets.only(
                                            left: 10.0, top: 5, bottom: 5),
                                        child: Text(
                                          'Lorem ipsum is a dummy text of dash dash compan including all of the incentives',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Spacing between the two containers
                        // Birthdays Container
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0xff6540C3)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 4,
                                  spreadRadius: 2,
                                ),
                              ],
                              color: Colors.white,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFF6540C3),
                                        Color(0xFF3E30A2),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Birthdays',
                                      style: AppFonts.Inter.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 10.0, left: 10, right: 12),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: SizedBox(
                                          height: 90,
                                          child: ListView.builder(
                                            shrinkWrap: true,
                                            controller:
                                                homeController.scrollController,
                                            scrollDirection: Axis.horizontal,
                                            itemCount: 10,
                                            itemBuilder: (context, index) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 8.0),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      children: [
                                                        ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          child: Image.asset(
                                                            "assets/images/profile.png",
                                                            height: 45,
                                                            width: 45,
                                                            fit: BoxFit.fill,
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                            width: 10),
                                                        Container(
                                                          height: 55,
                                                          width: 1,
                                                          color: const Color(
                                                              0xffABA2A2),
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(height: 6),
                                                    const Text(
                                                      'Ankit Verma',
                                                      style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 7),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Padding(
                                          padding: EdgeInsets.only(
                                              left: 15.0, bottom: 17),
                                          child: Icon(Icons.arrow_forward_ios,
                                              size: 16, color: Colors.grey),
                                        ),
                                        onPressed: () {
                                          homeController.scrollForward();
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Leaves & Service Anniversary
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Pending Task Container
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0xff6540C3)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 4,
                                  spreadRadius: 2,
                                ),
                              ],
                              color: Colors.white,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFF6540C3),
                                        Color(0xFF3E30A2),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Leaves',
                                      style: AppFonts.Inter.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      SizedBox(height: 8),
                                      Text(
                                        'Lorem ipsum is a dummy text of dash dash compan including all of the incentives',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Spacing between the two containers
                        // Birthdays Container
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0xff6540C3)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 4,
                                  spreadRadius: 2,
                                ),
                              ],
                              color: Colors.white,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFF6540C3),
                                        Color(0xFF3E30A2),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Service Anniversary',
                                      style: AppFonts.Inter.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 10.0, left: 10, right: 12),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: SizedBox(
                                          height: 90,
                                          child: ListView.builder(
                                            shrinkWrap: true,
                                            controller: homeController
                                                .scrollControllerotwo,
                                            scrollDirection: Axis.horizontal,
                                            itemCount: 10,
                                            // Example item count
                                            itemBuilder: (context, index) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 8.0),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Container(
                                                          width: 46,
                                                          height: 50,
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(8),
                                                          decoration:
                                                              BoxDecoration(
                                                            gradient:
                                                                const LinearGradient(
                                                              begin: Alignment
                                                                  .topCenter,
                                                              end: Alignment
                                                                  .bottomCenter,
                                                              colors: [
                                                                Color(
                                                                    0xFF6540C3),
                                                                Color(
                                                                    0xFF3E30A2),
                                                              ],
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5),
                                                          ),
                                                          child: Center(
                                                            // Using the image path passed into the function
                                                            child: Image.asset(
                                                              "assets/images/celebration.png",
                                                              color:
                                                                  Colors.white,
                                                              height: 25,
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                            width: 10),
                                                        Container(
                                                          height: 55,
                                                          width: 1,
                                                          color: const Color(
                                                              0xffABA2A2),
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(height: 6),
                                                    const Text(
                                                      'Holi',
                                                      style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 7),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Padding(
                                          padding: EdgeInsets.only(
                                              left: 15.0, bottom: 17),
                                          child: Icon(Icons.arrow_forward_ios,
                                              size: 16, color: Colors.grey),
                                        ),
                                        onPressed: homeController.scrollForward,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Expenses Claim & Holidays
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Pending Task Container
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0xff6540C3)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 4,
                                  spreadRadius: 2,
                                ),
                              ],
                              color: Colors.white,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFF6540C3),
                                        Color(0xFF3E30A2),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Expenses Claim',
                                      style: AppFonts.Inter.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Lorem ipsum is a dummy text of dash dash compan including all of the incentives',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(
                                        height: 16,
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Spacing between the two containers
                        // Birthdays Container
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0xff6540C3)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 4,
                                  spreadRadius: 2,
                                ),
                              ],
                              color: Colors.white,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFF6540C3),
                                        Color(0xFF3E30A2),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Holidays',
                                      style: AppFonts.Inter.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Container(
                                        height: 5,
                                        width: 5,
                                        // padding: EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors: [
                                              Color(0xFF6540C3),
                                              Color(0xFF3E30A2),
                                            ],
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(50),
                                        ),
                                      ),
                                      Image.asset(
                                        "assets/images/calender.png",
                                        height: 32,
                                      ),
                                      Text(
                                        "Christmas Day",
                                        style: AppFonts.Montserrat.copyWith(
                                            fontSize: 10, color: Colors.black),
                                      ),
                                    ],
                                  ),
                                ),
                                const Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 18.0),
                                  child: Divider(),
                                ),
                                const SizedBox(
                                  height: 22,
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Team Attendance
                    Container(
                      width: double.infinity,
                      // margin: const EdgeInsets.all(16.0),
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF6F42C1)),
                        // Purple border color
                        color: Colors.white,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header
                          Container(
                            height: 26,
                            padding: const EdgeInsets.symmetric(
                                vertical: 2, horizontal: 16),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color(0xFF6540C3),
                                  Color(0xFF3E30A2),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              "Team Attendance",
                              style: AppFonts.Inter.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            children: [
                              Card(
                                elevation: 4,
                                child: Container(
                                  height: 30,
                                  width: 100,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      "Total:",
                                      style: AppFonts.Montserrat.copyWith(
                                          fontSize: 10, color: Colors.black),
                                    ),
                                  ),
                                ),
                              ),
                              Card(
                                elevation: 4,
                                child: Container(
                                  height: 30,
                                  width: 112,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      "Present :",
                                      style: AppFonts.Montserrat.copyWith(
                                          fontSize: 10, color: Colors.black),
                                    ),
                                  ),
                                ),
                              ),
                              Card(
                                elevation: 4,
                                child: Container(
                                  height: 30,
                                  width: 110,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      "On Leave : ",
                                      style: AppFonts.Montserrat.copyWith(
                                          fontSize: 10, color: Colors.black),
                                    ),
                                  ),
                                ),
                              ),
                              Card(
                                elevation: 4,
                                child: Container(
                                  height: 30,
                                  width: 133,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      "Absent : ",
                                      style: AppFonts.Montserrat.copyWith(
                                          fontSize: 10, color: Colors.black),
                                    ),
                                  ),
                                ),
                              ),
                              Card(
                                elevation: 4,
                                child: Container(
                                  height: 30,
                                  width: 202,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      "Work from Home : :",
                                      style: AppFonts.Montserrat.copyWith(
                                          fontSize: 10, color: Colors.black),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // My Attendance & My Leave
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // My Attendance Container
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0xff6540C3)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 4,
                                  spreadRadius: 2,
                                ),
                              ],
                              color: Colors.white,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFF6540C3),
                                        Color(0xFF3E30A2),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      'My Attendance',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      buildInfoText("No of Days :"),
                                      buildInfoText("Present Days :"),
                                      buildInfoText("Absent Days :"),
                                      buildInfoText("Regularise Days :"),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        // Spacing between containers
                        // My Leave Container
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0xff6540C3)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 4,
                                  spreadRadius: 2,
                                ),
                              ],
                              color: Colors.white,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Header
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFF6540C3),
                                        Color(0xFF3E30A2),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      'My Leave',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      buildInfoText("Total Leave :"),
                                      buildInfoText("Leave Allowed :"),
                                      buildInfoText("Low Days :"),
                                      buildInfoText(""),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
            Obx(() {
              if (homeController.showDialogue.value) {
                return Positioned.fill(
                  child: Container(
                    color: Colors.black54, // Semi-transparent background
                    alignment: Alignment.center,
                    child: AlertDialog(
                      actionsPadding: EdgeInsets.zero,
                      contentPadding: EdgeInsets.zero,
                      titlePadding: EdgeInsets.zero,
                      title: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                          color: homeController.faceStatus.value == 'success'
                              ? homeController.attendanceStatus.value ==
                                      "success"
                                  ? AppColors.Purple
                                  : Colors.red
                              : Colors.red,
                        ),
                        child: Text(
                          homeController.faceStatus.value == 'success'
                              ? homeController.attendanceStatus.value == "true"
                                  ? "Attendance Logged"
                                  : "Attendance Failed"
                              : "Face Mismatch",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      content: Container(
                        padding: const EdgeInsets.fromLTRB(10, 20, 10, 0),
                        width: double.infinity,
                        child: Text(
                          homeController.faceStatus.value == 'success'
                              ? (homeController.attendanceMessage.value !=
                                          null &&
                                      homeController.attendanceMessage.value !=
                                          "null" &&
                                      homeController
                                          .attendanceMessage.value.isNotEmpty)
                                  ? homeController.attendanceMessage.value
                                  : "Attendance logging failed"
                              : "Face not recognized.",
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            homeController.showDialogue.value = false;
                            homeController.faceStatus.value = "";
                            homeController.faceName.value = "";
                          },
                          child: const Text("OK"),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return const SizedBox.shrink(); // Hide when no dialog
            }),
          ]),
        ),
      ),
    );
  }

  Widget buildInfoText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: AppFonts.Inter.copyWith(
          fontSize: 10,
          fontWeight: FontWeight.w400,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget get empProfileImage => Obx(() {
        final imageString = homeController.empImage.value;
        if (imageString.isNotEmpty) {
          try {
            final Uint8List imageBytes = base64Decode(imageString);
            return ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.memory(
                imageBytes,
                height: 90,
                width: 80,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _placeholderImage(); // fallback if image decoding fails
                },
              ),
            );
          } catch (e) {
            return _placeholderImage(); // fallback if base64 is invalid
          }
        } else {
          return _placeholderImage(); // fallback if image string is empty
        }
      });

  Widget _placeholderImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(
        "assets/images/profile.png",
        height: 90,
        width: 80,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildImageBanner() {
    final String imageString = homeController.logoImage.value;

    return Container(
      height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(
          image: _getImageProvider(imageString),
          fit: BoxFit.fill,
        ),
      ),
    );
  }

  ImageProvider _getImageProvider(String base64String) {
    try {
      if (base64String.isNotEmpty) {
        final Uint8List imageBytes = base64Decode(base64String);
        return MemoryImage(imageBytes);
      } else {
        return const AssetImage("assets/images/profile.png");
      }
    } catch (e) {
      return const AssetImage("assets/images/profile.png");
    }
  }
}

Widget buildAttendanceCard(String text, String image) {
  return Column(
    children: [
      Container(
        width: 46,
        height: 50,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF6540C3),
              Color(0xFF3E30A2),
            ],
          ),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Center(
          child: Image.asset(
            image,
            color: Colors.white,
            height: 25,
          ),
        ),
      ),
      const SizedBox(height: 10),
      Text(
        text,
        style: AppFonts.Montserrat.copyWith(fontSize: 10, color: Colors.black),
      ),
    ],
  );
}
