import 'package:flutter/material.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {

  // Roll numbers
  List<String> rollNumbers = [
    "101",
    "102",
    "103",
    "104",
    "105",
    "106",
  ];

  // true = Present, false = Absent
  Map<String, bool> attendance = {};

  @override
  void initState() {
    super.initState();

    // default all present
    for (var r in rollNumbers) {
      attendance[r] = true;
    }
  }

  /// CONFIRMATION POPUP
  void confirmToggle(String roll) {
    bool currentStatus = attendance[roll]!;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Confirm Change"),
          content: Text(
            "Mark Roll No $roll as ${currentStatus ? "Absent" : "Present"}?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  attendance[roll] = !currentStatus;
                });
                Navigator.pop(context);
              },
              child: const Text("Yes"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Attendance")),

      body: ListView.builder(
        itemCount: rollNumbers.length,
        itemBuilder: (context, index) {

          String roll = rollNumbers[index];
          bool isPresent = attendance[roll]!;

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: ListTile(
              title: Text("Roll No: $roll"),

              /// 🟢🔴 BUTTON (P / A)
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  isPresent ? Colors.green : Colors.red,
                ),
                onPressed: () => confirmToggle(roll),
                child: Text(
                  isPresent ? "P" : "A",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}