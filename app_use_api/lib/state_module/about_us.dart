import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Us"),
       
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Team work",
              // style: TextStyle(
              //   fontSize: 24,
              //   fontWeight: FontWeight.bold,
                
              // ),
            ),
            
            _buildTeamMember("1. Phol Somnang"),
            _buildTeamMember("2. Hen Hong"),
            _buildTeamMember("3. Sann Samnang"),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamMember(String name) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0), 
      child: Text(
        name,

      ),
    );
  }
}