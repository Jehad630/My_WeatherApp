import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class InfoWidget extends StatelessWidget {
  const InfoWidget({
    super.key, required this.color, required this.text, required this.fontSize,
  });
  final String text;
  final double fontSize;
 
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Color(0xffff8906),
      ),
      height: 100,
      width: 150,
      child: Center(
        child: Text(
          textAlign: TextAlign.center,
          text,
          style: GoogleFonts.poppins(
                        textStyle:TextStyle(
            color: color,
            fontSize: fontSize,
            fontWeight: FontWeight.w500,),
          ),
        ),
      ),
    );
  }
}
