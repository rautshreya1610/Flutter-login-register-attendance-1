import 'package:flutter/material.dart';
import 'attendance_page.dart';

class NextPage extends StatelessWidget {
  const NextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Login Successful ",
              style: TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 20),

            // ✅ NEW BUTTON
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AttendancePage(),
                  ),
                );
              },
              child: const Text("Go to Attendance"),
            ),
          ],
        ),
      ),
    );
  }
}