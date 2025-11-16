import 'package:flutter/material.dart';
import 'package:login_page/widgets/input_field.dart';
import 'package:login_page/widgets/membership.dart';
import 'package:login_page/widgets/gender.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _dobController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _customerIdController = TextEditingController();

  String _selectedGender = 'Male';
  String _selectedMembership = 'Classic';

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _customerIdController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email';
    }
    return null;
  }

  String? _validateMobile(String? value) {
    if (value == null || value.isEmpty) {
      return 'Mobile is required';
    }
    final mobileRegex = RegExp(r'^\+?[\d\s-]{10,}$');
    if (!mobileRegex.hasMatch(value)) {
      return 'Enter a valid mobile number';
    }
    return null;
  }

  String? _validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Form saved successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      // TODO: Add actual save logic here
    }
  }

  void _handleCancel() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _dobController.clear();
    _emailController.clear();
    _mobileController.clear();
    _customerIdController.clear();
    setState(() {
      _selectedGender = 'Male';
      _selectedMembership = 'Classic';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      body: Padding(
        padding: EdgeInsets.only(top: 60.0, bottom: 60.0, left: 120.0, right: 120.0),
        child: Card(
          shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(40.0)),
          elevation: 5.0,
          child: Container(
            child: Row(
              children: <Widget>[
                Container(
                  width: MediaQuery.of(context).size.width /3.3,
                  height: MediaQuery.of(context).size.height,
                  color: Colors.yellow[600],
                  child: Padding(
                    padding: EdgeInsets.only(top: 70.0, right: 50.0, left: 50.0), 
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Column(
                        children: <Widget>[
                        
                          Container(
                            child: CircleAvatar(
                              backgroundColor: Colors.black87,
                              backgroundImage: NetworkImage(
                                'https://jideguru.github.io/static/img/profile.png',
                              ),
                              radius: 70.0,
                            ),
                          ),


                          SizedBox(height: 60.0,),
                        
                    
                          Container(
                            padding: EdgeInsets.only(
                              top: 5.0, 
                              bottom: 5.0
                            ),
                            child: Text(
                              "Let's get you set up",
                              style: TextStyle(
                                fontSize: 30.0,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),

                          SizedBox(height: 5.0,),


                          Container(
                            padding: EdgeInsets.only(
                              top: 5.0, 
                              bottom: 5.0
                            ),
                            child: Text(
                              "It should only take a couple of minutes to pair with your watch",
                              style: TextStyle(
                                fontSize: 18.0,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),

                          SizedBox(height: 50.0,),


                          Container(
                            child: CircleAvatar(
                              backgroundColor: Colors.black87,
                              child: Text(
                                ">", 
                                style: TextStyle(color: Colors.yellow),
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),
                  ),
                ),




                Container(
                  padding: EdgeInsets.only(top: 40.0, right: 70.0, left: 70.0, bottom: 40.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: <Widget>[

                        //InputField Widget from the widgets folder
                        InputField(
                          label: "Name",
                          content: "Name",
                          controller: _nameController,
                          validator: (value) => _validateRequired(value, 'Name'),
                        ),

                        SizedBox(height: 20.0),

                        //Gender Widget from the widgets folder
                        Gender(
                          selectedGender: _selectedGender,
                          onGenderChanged: (gender) {
                            setState(() {
                              _selectedGender = gender;
                            });
                          },
                        ),

                        SizedBox(height: 20.0),


                        //InputField Widget from the widgets folder
                        InputField(
                          label: "Date of birth",
                          content: "01/02/1986",
                          controller: _dobController,
                          validator: (value) => _validateRequired(value, 'Date of birth'),
                        ),


                        SizedBox(height: 20.0),


                        //InputField Widget from the widgets folder
                        InputField(
                          label: "Email",
                          content: "yo@seethat.com",
                          controller: _emailController,
                          validator: _validateEmail,
                        ),

                        SizedBox(height: 20.0),



                        InputField(
                          label: "Mobile",
                          content: "+22994684468",
                          controller: _mobileController,
                          validator: _validateMobile,
                        ),


                        SizedBox(height: 20.0),

                        //InputField Widget from the widgets folder
                        InputField(
                          label: "Customer ID",
                          content: "22223311111",
                          controller: _customerIdController,
                          validator: (value) => _validateRequired(value, 'Customer ID'),
                        ),


                        SizedBox(height: 40.0,),

                        //Membership Widget from the widgets folder
                        Membership(
                          selectedMembership: _selectedMembership,
                          onMembershipChanged: (membership) {
                            setState(() {
                              _selectedMembership = membership;
                            });
                          },
                        ),

                        SizedBox(height: 40.0,),

                        Row(
                          children: <Widget>[
                            SizedBox(width: 170.0,),
                            FlatButton(
                              color: Colors.grey[200],
                              onPressed: _handleCancel,
                              child: Text(
                                "Cancel"
                              ),
                            ),

                            SizedBox(width: 20.0,),

                            FlatButton(
                              color: Colors.greenAccent,
                              onPressed: _handleSave,
                              child: Text(
                                "Save",
                                style: TextStyle(
                                  color: Colors.white
                                ),
                              ),
                            ),
                          ],
                        ),

                      ],
                    ),
                  ),

                ),

              ],
            ),
          ),
        ),
      ),
    );
  }

}
