import 'package:flutter/material.dart';

class BerandaPage extends StatefulWidget {
  final Function(String, String) onDataSubmit;
  const BerandaPage({super.key, required this.onDataSubmit});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final TextEditingController summaryController = TextEditingController();
  final TextEditingController pengalamanController = TextEditingController();

  void _confirmSubmit() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Apakah kamu yakin?"),
        content: const Text("Apakah kamu akan menambahkan data?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("NO", style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () {
              widget.onDataSubmit(summaryController.text, pengalamanController.text);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Berhasil menambahkan data!")),
              );
            },
            child: const Text("YES", style: TextStyle(color: Colors.blue)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Beranda", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Input Data Profile",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            // Field Summary
            TextField(
              controller: summaryController,
              decoration: InputDecoration(
                labelText: "Summary",
                prefixIcon: const Icon(Icons.description),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              maxLines: 3, // Agar lebih luas seperti di video
            ),
            const SizedBox(height: 20),
            // Field Pengalaman Kerja
            TextField(
              controller: pengalamanController,
              decoration: InputDecoration(
                labelText: "Pengalaman Kerja",
                prefixIcon: const Icon(Icons.work),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 30),
            // Tombol Submit
            ElevatedButton(
              onPressed: _confirmSubmit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                "Submit",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}