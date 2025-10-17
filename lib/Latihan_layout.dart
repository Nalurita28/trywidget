import 'package:flutter/material.dart';

class Latihanlayout extends StatelessWidget {
const Latihanlayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: const Text(
          'Latihan Layout',
          style: TextStyle(fontSize:20, color: Colors.white),
          ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular( 8.0),
              ),
              child: Column(
                children: [
                  Text(
                    'Qisti Nalurita',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                  ), // textstyle
                  ), // text
                    Text(
                    'C2383207033',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white,fontSize: 24.0),
              ),
            ],
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Image.asset(
            'assets/images/flutter.png',
            height: 200,
            fit: BoxFit.cover,
          ),
        ),
      ],
    ),
    ),
      ),
    );
  }
}
