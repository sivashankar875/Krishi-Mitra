import 'package:flutter/material.dart';
import 'district_screen.dart';

class StateScreen extends StatefulWidget {
  final String cropName;
  final String varietyName;

  const StateScreen({
    super.key,
    required this.cropName,
    required this.varietyName,
  });

  @override
  State<StateScreen> createState() => _StateScreenState();
}

class _StateScreenState extends State<StateScreen> {
  final List<String> states = [
    "Andhra Pradesh",
    "Telangana",
    "Karnataka",
    "Tamil Nadu",
    "Kerala",
    "Maharashtra",
    "Gujarat",
    "Punjab",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select State"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: states.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(
                states[index],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DistrictScreen(
                      stateName: states[index],
                      cropName: widget.cropName,
                      varietyName: widget.varietyName,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}