import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:login_page/services/auth_service.dart';
import 'package:login_page/utils/validators.dart';
import 'package:login_page/widgets/password_field.dart';

class RegistrationScreen extends StatefulWidget {
  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _dobController = TextEditingController();
  final _customerIdController = TextEditingController();
  
  String? _selectedGender;
  String? _selectedMembership;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    _customerIdController.dispose();
    super.dispose();
  }

  Future<void> _handleRegistration() async {
    if (_formKey.currentState!.validate()) {
      final authService = Provider.of<AuthService>(context, listen: false);
      
      final success = await authService.register(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
        phone: _phoneController.text.trim(),
        dateOfBirth: _dobController.text.trim(),
        gender: _selectedGender,
        membership: _selectedMembership,
        customerId: _customerIdController.text.trim(),
      );

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Registration successful!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop(); // Go back to login
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authService.errorMessage ?? 'Registration failed'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);

    return Scaffold(
      backgroundColor: Colors.blue[50],
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 120.0, vertical: 60.0),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40.0),
              ),
              elevation: 5.0,
              child: Container(
                padding: EdgeInsets.all(60.0),
                child: Row(
                  children: <Widget>[
                    // Left side - Info section
                    Expanded(
                      flex: 1,
                      child: Container(
                        padding: EdgeInsets.all(40.0),
                        decoration: BoxDecoration(
                          color: Colors.yellow[600],
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            CircleAvatar(
                              backgroundColor: Colors.black87,
                              backgroundImage: NetworkImage(
                                'https://jideguru.github.io/static/img/profile.png',
                              ),
                              radius: 70.0,
                            ),
                            SizedBox(height: 40.0),
                            Text(
                              "Let's get you set up",
                              style: TextStyle(
                                fontSize: 30.0,
                                fontWeight: FontWeight.w900,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 20.0),
                            Text(
                              "It should only take a couple of minutes to create your account",
                              style: TextStyle(fontSize: 18.0),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(width: 60.0),

                    // Right side - Registration form
                    Expanded(
                      flex: 1,
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            Text(
                              'Register',
                              style: TextStyle(
                                fontSize: 36.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 30.0),

                            // Name field
                            TextFormField(
                              controller: _nameController,
                              validator: Validators.validateName,
                              decoration: InputDecoration(
                                labelText: 'Name',
                                hintText: 'Enter your name',
                                prefixIcon: Icon(Icons.person_outlined),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                filled: true,
                                fillColor: Colors.blue[50],
                              ),
                            ),

                            SizedBox(height: 20.0),

                            // Email field
                            TextFormField(
                              controller: _emailController,
                              validator: Validators.validateEmail,
                              decoration: InputDecoration(
                                labelText: 'Email',
                                hintText: 'Enter your email',
                                prefixIcon: Icon(Icons.email_outlined),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                filled: true,
                                fillColor: Colors.blue[50],
                              ),
                            ),

                            SizedBox(height: 20.0),

                            // Password field
                            TextFormField(
                              controller: _passwordController,
                              obscureText: true,
                              validator: Validators.validatePassword,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                hintText: 'Enter your password',
                                prefixIcon: Icon(Icons.lock_outlined),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                filled: true,
                                fillColor: Colors.blue[50],
                              ),
                            ),

                            SizedBox(height: 20.0),

                            // Phone field
                            TextFormField(
                              controller: _phoneController,
                              validator: Validators.validatePhone,
                              decoration: InputDecoration(
                                labelText: 'Mobile',
                                hintText: '+22994684468',
                                prefixIcon: Icon(Icons.phone_outlined),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                filled: true,
                                fillColor: Colors.blue[50],
                              ),
                            ),

                            SizedBox(height: 20.0),

                            // Date of birth field
                            TextFormField(
                              controller: _dobController,
                              validator: Validators.validateDateOfBirth,
                              decoration: InputDecoration(
                                labelText: 'Date of Birth',
                                hintText: 'DD/MM/YYYY',
                                prefixIcon: Icon(Icons.calendar_today_outlined),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                filled: true,
                                fillColor: Colors.blue[50],
                              ),
                            ),

                            SizedBox(height: 20.0),

                            // Gender selection
                            Row(
                              children: <Widget>[
                                Text('Gender: ', style: TextStyle(fontSize: 16.0)),
                                SizedBox(width: 20.0),
                                Expanded(
                                  child: RadioListTile<String>(
                                    title: Text('Male'),
                                    value: 'Male',
                                    groupValue: _selectedGender,
                                    onChanged: (value) {
                                      setState(() {
                                        _selectedGender = value;
                                      });
                                    },
                                  ),
                                ),
                                Expanded(
                                  child: RadioListTile<String>(
                                    title: Text('Female'),
                                    value: 'Female',
                                    groupValue: _selectedGender,
                                    onChanged: (value) {
                                      setState(() {
                                        _selectedGender = value;
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 20.0),

                            // Membership selection
                            DropdownButtonFormField<String>(
                              value: _selectedMembership,
                              decoration: InputDecoration(
                                labelText: 'Membership',
                                prefixIcon: Icon(Icons.account_balance_wallet),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                filled: true,
                                fillColor: Colors.blue[50],
                              ),
                              items: ['Classic', 'Silver', 'Gold']
                                  .map((membership) => DropdownMenuItem(
                                        value: membership,
                                        child: Text(membership),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                setState(() {
                                  _selectedMembership = value;
                                });
                              },
                            ),

                            SizedBox(height: 20.0),

                            // Customer ID field
                            TextFormField(
                              controller: _customerIdController,
                              validator: Validators.validateCustomerId,
                              decoration: InputDecoration(
                                labelText: 'Customer ID',
                                hintText: 'Enter customer ID',
                                prefixIcon: Icon(Icons.badge_outlined),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                filled: true,
                                fillColor: Colors.blue[50],
                              ),
                            ),

                            SizedBox(height: 30.0),

                            // Buttons
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: <Widget>[
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Text('Cancel'),
                                ),
                                SizedBox(width: 20.0),
                                ElevatedButton(
                                  onPressed: authService.isLoading ? null : _handleRegistration,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.greenAccent,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 40.0,
                                      vertical: 15.0,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                  ),
                                  child: authService.isLoading
                                      ? CircularProgressIndicator(color: Colors.white)
                                      : Text(
                                          'Register',
                                          style: TextStyle(
                                            fontSize: 16.0,
                                            color: Colors.white,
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
        ),
      ),
    );
  }
}
