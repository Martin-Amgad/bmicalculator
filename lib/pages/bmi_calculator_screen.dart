import "package:bmicalculator/utils/colors.dart";
import "package:bmicalculator/pages/resultscreen.dart";
import "package:flutter/material.dart";

class bmicalculatorScreen extends StatefulWidget {
  const bmicalculatorScreen({super.key});

  @override
  State<bmicalculatorScreen> createState() => _bmicalculatorScreenState();

  // This class will handle the BMI calculator logic and UI
  // Add properties, methods, and UI elements as needed
}

class _bmicalculatorScreenState extends State<bmicalculatorScreen> {
  bool ismale = false;
  int height = 170;
  int weight = 60;
  int age = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        centerTitle: true,
        title: Text(
          'BMI Calculator',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: [
              MaleAndFemale(),
              SizedBox(height: 10),
              HeightSlider(),
              SizedBox(height: 10),
              WeightAndAge(),
              SizedBox(height: 10),
              calculatebtn(),
            ],
          ),
        ),
      ),
    );
  }

  Expanded MaleAndFemale() {
    return Expanded(
      child: Container(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    ismale = true;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: ismale
                        ? AppColors.primaryColor
                        : AppColors.cardColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.male, size: 100, color: Colors.white),
                      Text(
                        'male',
                        style: TextStyle(color: AppColors.greyColor),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    ismale = false;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: ismale
                        ? AppColors.cardColor
                        : AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.female, size: 100, color: Colors.white),
                      Text(
                        'female',
                        style: TextStyle(color: AppColors.greyColor),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Expanded HeightSlider() {
    return Expanded(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.cardColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Height',
                style: TextStyle(fontSize: 20, color: AppColors.greyColor),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '${height.toString()}',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'cm',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Slider(
                value: height.toDouble(),
                onChanged: (value) {
                  setState(() {
                    height = value.toInt();
                  });
                },
                min: 70,
                max: 220,
                activeColor: AppColors.primaryColor,
                inactiveColor: AppColors.greyColor,
              ),
            ],
          ), ////////////////////////////////
        ),
      ),
    );
  }

  Expanded WeightAndAge() {
    return Expanded(
      child: Container(
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Weight',
                        style: TextStyle(fontSize: 15, color: Colors.white),
                      ),
                      Text(
                        '${weight.toString()}',

                        style: TextStyle(fontSize: 40, color: Colors.white),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.greyColor,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () {
                              setState(() {
                                if (weight == 0) {
                                  weight = 0;
                                } else {
                                  weight--;
                                }
                              });
                            },
                            icon: Icon(Icons.remove),
                          ),
                          IconButton(
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.greyColor,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () {
                              setState(() {
                                weight++;
                              });
                            },
                            icon: Icon(Icons.add),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(width: 10),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardColor,

                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Age',
                        style: TextStyle(fontSize: 15, color: Colors.white),
                      ),
                      Text(
                        '${age.toString()}',
                        style: TextStyle(fontSize: 40, color: Colors.white),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.greyColor,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () {
                              setState(() {
                                if (age == 0) {
                                  age = 0;
                                } else {
                                  age--;
                                }
                              });
                            },
                            icon: Icon(Icons.remove),
                          ),
                          IconButton(
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.greyColor,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () {
                              setState(() {
                                age++;
                              });
                            },
                            icon: Icon(Icons.add),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ), ///////
        ),
      ),
    );
  }

  SizedBox calculatebtn() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        onPressed: () {
          double result = weight / (height * height * 0.0001);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Resultscreen(result: result),
            ),
          );
        },

        child: Text(
          'Calculate',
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
