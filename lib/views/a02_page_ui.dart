// ignore_for_file: sort_child_properties_last

import 'package:flutter_landing_app/views/a01_page_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class A02PageUI extends StatefulWidget {
  const A02PageUI({super.key});

  @override
  State<A02PageUI> createState() => _A02PageUIState();
}

class _A02PageUIState extends State<A02PageUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.04,
              ),
              Text(
                'Welcome to SAU',
                style: GoogleFonts.outfit(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF464444),
                ),
              ),
              Text(
                'ยินดีต้อนรับสู่มหาวิทยาลัยเอเชียอาคเนย์',
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  fontWeight: FontWeight.w300,
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.08,
              ),
              // ช่องกรอก Username
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Username , Email & Phone Number',
                    hintStyle: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF666161),
                    ),
                    filled: true,
                    fillColor: const Color(0xFFF3F3F3),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 19,
                      vertical: 20,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              // ช่องกรอก Password
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    hintStyle: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF666161),
                    ),
                    filled: true,
                    fillColor: const Color(0xFFF3F3F3),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 19,
                      vertical: 20,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 13,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: EdgeInsets.only(right: 15),
                  child: Text(
                    'Forgot Password ?',
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF2D2626),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 25,
              ),
              // ปุ่ม Sign in กดแล้วเปิดไปหน้า A01PageUI
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const A01PageUI()),
                  );
                },
                child: Text(
                  'Sign in',
                  style: GoogleFonts.outfit(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF89AEE),
                  fixedSize: Size(
                    MediaQuery.of(context).size.width,
                    59.0,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 3,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.white,
                            const Color(0xFFF89AEE),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 7),
                    child: Text(
                      'Or Sign up With',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF555252),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 3,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFFF89AEE),
                            Colors.white,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              // ปุ่ม social login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  socialButton('assets/images/google_logo.png'),
                  SizedBox(width: 16),
                  socialButton('assets/images/facebook_logo.png'),
                  SizedBox(width: 16),
                  socialButton('assets/images/apple_logo.png'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // วงกลมใส่โลโก้ social
  Widget socialButton(String image) {
    return Container(
      width: 52,
      height: 52,
      padding: EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: const Color(0xFFECE9EC),
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFFF89AEE),
          width: 0.5,
        ),
      ),
      child: Image.asset(
        image,
        fit: BoxFit.contain,
      ),
    );
  }
}
