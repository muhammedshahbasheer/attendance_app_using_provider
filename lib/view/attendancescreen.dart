import 'package:attendance_app_using_provider/controller/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Attendancescreen extends StatelessWidget {
  Attendancescreen({super.key});
  final TextEditingController studentdata = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<atprovider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance Tracker"),
        backgroundColor: Colors.teal.shade700,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Input row
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: studentdata,
                      decoration: InputDecoration(
                        hintText: "Enter student name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton.icon(
                    onPressed: () {
                      final text = studentdata.text.trim();
                      if (text.isNotEmpty) {
                        provider.markattendance(text);
                        studentdata.clear();
                      }
                    },
                    icon: const Icon(Icons.person_add),
                    label: const Text("Add"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Attendance list
              Expanded(
                child: ListView.builder(
                  itemCount: provider.studentdata.length,
                  itemBuilder: (context, index) {
                    final attdata = provider.studentdata[index];

                    return Card(
                      elevation: 4,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        title: Text(
                          attdata.attendancedata,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            decoration: attdata.present
                                ? TextDecoration.lineThrough
                                : null,
                            color:
                                attdata.present ? Colors.green.shade800 : Colors.black87,
                          ),
                        ),
                        trailing: ToggleButtons(
                          borderRadius: BorderRadius.circular(8),
                          selectedColor: Colors.white,
                          fillColor: attdata.present ? Colors.green : Colors.red,
                          color: Colors.black,
                          constraints: const BoxConstraints(
                            minHeight: 36.0,
                            minWidth: 70.0,
                          ),
                          children: const [
                            Icon(Icons.check_circle, size: 20),
                            Icon(Icons.cancel, size: 20),
                          ],
                          isSelected: [attdata.present, !attdata.present],
                          onPressed: (selectIndex) {
                            if ((selectIndex == 0 && !attdata.present) ||
                                (selectIndex == 1 && attdata.present)) {
                              provider.mark(index);
                            }
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
