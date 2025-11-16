import 'package:flutter/material.dart';

class Membership extends StatelessWidget {
  final String selectedMembership;
  final Function(String) onMembershipChanged;

  Membership({
    required this.selectedMembership,
    required this.onMembershipChanged,
  });

  Widget _buildMembershipOption(String type, Color? iconColor) {
    bool isSelected = selectedMembership == type;
    return Row(
      children: [
        GestureDetector(
          onTap: () => onMembershipChanged(type),
          child: CircleAvatar(
            backgroundColor: isSelected ? Colors.blue : Colors.blue[50],
            child: Icon(
              Icons.account_balance_wallet,
              color: isSelected ? Colors.white : Colors.grey,
            ),
          ),
        ),
        SizedBox(width: 10.0),
        Container(
          width: type == 'Classic' || type == 'Silver' ? 50.0 : 90.0,
          child: Text(
            type,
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
            SizedBox(
              width: 40.0,
            ),
            _buildMembershipOption('Classic', null),
            _buildMembershipOption('Silver', null),
            SizedBox(width: 10.0),
            _buildMembershipOption('Gold', null),
          ],
        );
      },
    );
  }
}
