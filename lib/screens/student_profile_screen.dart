import 'package:flutter/material.dart';

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({super.key});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  // State Variables
  String name = "Sanskriti";
  String email = "sanskriti@gmail.com";

  bool showDetails = false;
  bool isDarkMode = false;

  int profileViews = 0;

  TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    super.initState();

    print("Student Profile Screen Opened");

    nameController.text = name;
  }

  @override
  void dispose() {
    print("Student Profile Screen Closed");

    nameController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      isDarkMode ? Colors.grey.shade900 : Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Student Profile"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [

            // TextField
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Enter Student Name",
                border: OutlineInputBorder(),
              ),
            ),

            Container(
              color: Colors.deepPurple,
            child:const SizedBox(height: 40),

            ),
            // Save Button
            ElevatedButton(
              onPressed: () {
                setState(() {
                  name = nameController.text;
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Name Updated Successfully"),
                  ),
                );
              },
              child: const Text("Save Name"),
            ),

            const SizedBox(height: 20),

            // Profile Card
            Card(
              color: Colors.pink,
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "Student Profile",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Divider(),

                    Text(
                      "Name: $name",
                      style: const TextStyle(fontSize: 18),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Email: $email",
                      style: const TextStyle(fontSize: 18),
                    ),

                    const SizedBox(height: 16),

                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          showDetails = !showDetails;
                        });
                      },
                      child: Text(
                        showDetails
                            ? "Hide Details"
                            : "Show Details",
                      ),
                    ),

                    const SizedBox(height: 10),

                    if (showDetails)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [

                          Text(
                            "Age: 22",
                            style: TextStyle(fontSize: 16),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "Course: Flutter Development",
                            style: TextStyle(fontSize: 16),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "City: Prayagraj",
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Counter Section
            Text(
              "Profile Viewed: $profileViews",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  profileViews++;
                });
              },
              child: const Text("Increase View Count"),
            ),

            const SizedBox(height: 20),

            // Dark Mode Switch
            Card(
              child: ListTile(
                title: const Text("Dark Mode"),
                trailing: Switch(
                  value: isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      isDarkMode = value;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}