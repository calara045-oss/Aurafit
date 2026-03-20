import 'package:aurafit_app/widgets/height_selector.dart';
import 'package:aurafit_app/widgets/sex_selector.dart';
import 'package:aurafit_app/widgets/weight_age_selector.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Center(
                child: Text(
                  'M E N U',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/home');
              },
              leading: Icon(Icons.home),
              title: Text('Home'),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/widgets');
              },
              leading: Icon(Icons.widgets),
              title: Text('Widgets'),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: Text('AuraFit'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          SizedBox(height: 24),
          SexSelector(),
          SizedBox(height: 24),
          HeightSelector(),
          SizedBox(height: 24),
          WeightAgeSelector(),
          SizedBox(height: 24),
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/bmi-result');
            },
            child: Text('Calculate BMI', style: TextStyle(fontSize: 18)),
          ),
          SizedBox(height: 48),
        ],
      ),
    );
  }
}
