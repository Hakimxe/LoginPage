import 'package:flutter/material.dart';

class Gender extends StatelessWidget {
  final String selectedGender;
  final Function(String) onGenderChanged;

  Gender({
    required this.selectedGender,
    required this.onGenderChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Row(
          children: <Widget>[
            Container(
              width: 80.0,
              child: Text(
                "Gender",
                textAlign: TextAlign.left,
              ),
            ),
            SizedBox(
              width: 40.0,
            ),
            GestureDetector(
              onTap: () => onGenderChanged('Male'),
              child: CircleAvatar(
                backgroundColor: selectedGender == 'Male'
                  ? Colors.blue
                  : Colors.blue[50],
                child: Icon(
                  Icons.face,
                  color: selectedGender == 'Male'
                    ? Colors.white
                    : Colors.grey,
                ),
              ),
            ),
            SizedBox(
              width: 30.0,
            ),
            Container(
              width: 70.0,
              child: Text(
                "Male",
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontWeight: selectedGender == 'Male'
                    ? FontWeight.bold
                    : FontWeight.normal,
                ),
              ),
            ),
            GestureDetector(
              onTap: () => onGenderChanged('Female'),
              child: CircleAvatar(
                backgroundColor: selectedGender == 'Female'
                  ? Colors.blue
                  : Colors.blue[50],
                child: Icon(
                  Icons.face,
                  color: selectedGender == 'Female'
                    ? Colors.white
                    : Colors.grey,
                ),
              ),
            ),
            SizedBox(
              width: 30.0,
            ),
            Container(
              width: 140.0,
              child: Text(
                "Female",
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontWeight: selectedGender == 'Female'
                    ? FontWeight.bold
                    : FontWeight.normal,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
