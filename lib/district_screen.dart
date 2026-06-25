import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'market_screen.dart';

class DistrictScreen extends StatefulWidget {
  final String stateName;
  final String cropName;
  final String varietyName;

  const DistrictScreen({
    super.key,
    required this.stateName,
    required this.cropName,
    required this.varietyName,
  });

  @override
  State<DistrictScreen> createState() => _DistrictScreenState();
}

class _DistrictScreenState extends State<DistrictScreen> {
  List<String> districts = [];

  @override
  void initState() {
    super.initState();
    loadDistricts();
  }

  Future<void> loadDistricts() async {
  try {
    final String response =
        await rootBundle.loadString('assets/data/districts.json');

    final data = json.decode(response);

    setState(() {
      districts = List<String>.from(
        data[widget.stateName] ?? [],
      );
    });

    print("Loaded districts: ${districts.length}");
  } catch (e) {
    print("DISTRICT ERROR: $e");

    setState(() {
      districts = [
        "Test District 1",
        "Test District 2",
        "Test District 3",
      ];
    });
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.stateName),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: districts.isEmpty
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              itemCount: districts.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(
                      districts[index],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MarketScreen(
                            stateName: widget.stateName,
                            districtName: districts[index],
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