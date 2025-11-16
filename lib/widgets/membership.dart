import 'package:flutter/material.dart';

class Membership extends StatefulWidget {
  final String? initialValue;
  final Function(String)? onChanged;

  Membership({this.initialValue, this.onChanged});

  @override
  _MembershipState createState() => _MembershipState();
}

class _MembershipState extends State<Membership> {
  String? _selectedMembership;

  @override
  void initState() {
    super.initState();
    _selectedMembership = widget.initialValue;
  }

  void _selectMembership(String membership) {
    setState(() {
      _selectedMembership = membership;
    });
    if (widget.onChanged != null) {
      widget.onChanged!(membership);
    }
  }

  Widget _buildMembershipOption(String membership) {
    final isSelected = _selectedMembership == membership;
    
    return Row(
      children: <Widget>[
        GestureDetector(
          onTap: () => _selectMembership(membership),
          child: CircleAvatar(
            backgroundColor: isSelected ? Colors.blue[300] : Colors.blue[50],
            child: Icon(
              Icons.account_balance_wallet,
              color: isSelected ? Colors.white : Colors.grey,
            ),
          ),
        ),
        SizedBox(width: 10.0),
        Container(
          width: membership == 'Classic' || membership == 'Silver' ? 50.0 : 90.0,
          child: Text(
            membership,
            textAlign: TextAlign.left,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Row(
          children: <Widget>[
            Container(
              width: 90.0,
              child: Text(
                "Membership",
                textAlign: TextAlign.left,
              ),
            ),
            SizedBox(width: 40.0),
            _buildMembershipOption('Classic'),
            SizedBox(width: 10.0),
            _buildMembershipOption('Silver'),
            SizedBox(width: 10.0),
            _buildMembershipOption('Gold'),
          ],
        );
      },
    );
  }
}
