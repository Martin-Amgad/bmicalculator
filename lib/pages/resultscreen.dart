import "package:bmicalculator/utils/colors.dart";
import 'package:flutter/material.dart';

class Resultscreen extends StatelessWidget {
  final double result;
  int resultindex = 1;
  Resultscreen({super.key, required this.result});

  String getCategory() {
    if (result < 18.5) {
      resultindex = 0;
      return 'Underweight';
    } else if (result > 18.5 && result < 25) {
      resultindex = 1;
      return 'Normal';
    } else if (result > 25 && result < 30) {
      resultindex = 2;
      return 'Overweight';
    } else if (result > 30 && result < 35) {
      resultindex = 3;
      return 'Obese';
    } else {
      resultindex = 4;
      return 'Extremely Obese';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Your Result',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 80),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.cardColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${getCategory()}',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: getResultColor(),
                          ),
                        ),
                        SizedBox(height: 30),
                        Text(
                          '${result.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 150),
                calculatebtn(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color getResultColor() {
    return switch (resultindex) {
      0 => Colors.red, // Underweight
      1 => Colors.green, // Normal
      2 => Colors.orange, // Overweight
      3 => Colors.deepOrange, // Obese
      4 => Colors.purple, // Extremely Obese
      _ => Colors.white, // Default (fallback)
    };
  }

  SizedBox calculatebtn(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        onPressed: () {
          Navigator.pop(context);
        },

        child: Text(
          'Re-Calculate',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
