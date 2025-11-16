import 'package:flutter/material.dart';

class Gender extends StatefulWidget {
  final String? initialValue;
  final Function(String)? onChanged;

  Gender({this.initialValue, this.onChanged});

  @override
  _GenderState createState() => _GenderState();
}

class _GenderState extends State<Gender> {
  String? _selectedGender;

  @override
  void initState() {
    super.initState();
    _selectedGender = widget.initialValue;
  }

  void _selectGender(String gender) {
    setState(() {
      _selectedGender = gender;
    });
    if (widget.onChanged != null) {
      widget.onChanged!(gender);
    }
  }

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
              onTap: () => _selectGender('Male'),
              child: CircleAvatar(
                backgroundColor: _selectedGender == 'Male' 
                    ? Colors.blue[300] 
                    : Colors.blue[50],
                child: Icon(
                  Icons.face,
                  color: _selectedGender == 'Male' 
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
                  fontWeight: _selectedGender == 'Male' 
                      ? FontWeight.bold 
                      : FontWeight.normal,
                ),
              ),
            ),
            GestureDetector(
              onTap: () => _selectGender('Female'),
              child: CircleAvatar(
                backgroundColor: _selectedGender == 'Female' 
                    ? Colors.blue[300] 
                    : Colors.blue[50],
                child: Icon(
                  Icons.face,
                  color: _selectedGender == 'Female' 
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
                  fontWeight: _selectedGender == 'Female' 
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
