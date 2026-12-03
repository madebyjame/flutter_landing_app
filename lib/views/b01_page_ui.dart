// ignore_for_file: sort_child_properties_last

import 'package:flutter_landing_app/views/b02_page_ui.dart';
import 'package:flutter_landing_app/views/b03_page_ui.dart';
import 'package:material_ui/material_ui.dart';

class B01PageUI extends StatefulWidget {
  const B01PageUI({super.key});

  @override
  State<B01PageUI> createState() => _B01PageUIState();
}

class _B01PageUIState extends State<B01PageUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // วงกลมตกแต่งมุมขวาบน
          Positioned(
            top: -327,
            right: -355,
            child: Container(
              width: 635,
              height: 635,
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FF),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: -142,
            right: -125,
            child: Container(
              width: 496,
              height: 496,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFF8F9FF),
                  width: 3,
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 22),
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/img_b1.png',
                      height: MediaQuery.of(context).size.height * 0.45,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.04,
                    ),
                    Text(
                      'Discover Your\nDream Job here',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1F41BB),
                      ),
                    ),
                    SizedBox(
                      height: 23,
                    ),
                    Text(
                      'Explore all the existing job roles based on your interest and study major',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.08,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // ปุ่ม Login เปิดไปหน้า B02PageUI
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const B02PageUI(),
                              ),
                            );
                          },
                          child: Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1F41BB),
                            elevation: 10,
                            shadowColor: const Color(0xFFCBD6FF),
                            fixedSize: Size(160, 60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 30,
                        ),
                        // ปุ่ม Register เปิดไปหน้า B03PageUI
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const B03PageUI(),
                              ),
                            );
                          },
                          child: Text(
                            'Register',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF0A0A0A),
                            ),
                          ),
                          style: TextButton.styleFrom(
                            fixedSize: Size(160, 60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
