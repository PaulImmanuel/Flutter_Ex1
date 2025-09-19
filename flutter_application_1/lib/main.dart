import 'package:flutter/material.dart';

void main() {
  runApp(const EducationalVideoApp());
}

class EducationalVideoApp extends StatelessWidget {
  const EducationalVideoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Educational Video App',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Educational Video App', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.deepPurple,
          
          // Add this line to center the title
          centerTitle: true, 
          
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('Learn Something New Today!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.school, color: Colors.deepPurple, size: 30),
                    Icon(Icons.science_outlined, color: Colors.teal, size: 30),
                    Icon(Icons.book_online, color: Colors.orange, size: 30),
                  ],
                ),
                SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search for a topic...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      textStyle: TextStyle(fontSize: 16)),
                  icon: Icon(Icons.video_library),
                  label: Text('Browse Courses'),
                ),
                SizedBox(height: 20),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: Image.network(
                    'https://images.unsplash.com/photo-1541339907198-e08756dedf3f?q=80&w=2070&auto=format&fit=crop',
                    width: 400,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}