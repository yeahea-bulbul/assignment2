import 'package:flutter/material.dart';

void main() {
  runApp(const Assignment2());
}

class Assignment2 extends StatelessWidget {
  const Assignment2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Course UI',
      theme: ThemeData(fontFamily: 'Roboto', useMaterial3: true),
      home: const CoursePage(),
    );
  }
}

/* ---------------- COURSE MODEL ---------------- */

class Course {
  final String image;
  final String title;
  final String batch;
  final String duration;

  Course({
    required this.image,
    required this.title,
    required this.batch,
    required this.duration,
  });
}

/* ---------------- COURSE DATA ---------------- */

final List<Course> courses = [
  Course(
    image: 'assets/mern.jpg',
    title: 'Full Stack Web Development with JavaScript (MERN)',
    batch: 'Batch 18',
    duration: '60 Days',
  ),
  Course(
    image: 'assets/python.jpg',
    title: 'Full Stack Web Development with Python, Django & React',
    batch: 'Batch 09',
    duration: '80 Days',
  ),
  Course(
    image: 'assets/dotnet.jpg',
    title: 'Full Stack Web Development with ASP.Net Core',
    batch: 'Batch 07',
    duration: '90 Days',
  ),
  Course(
    image: 'assets/sqa.jpg',
    title: 'SQA: Manual & Automated Testing',
    batch: 'Batch 13',
    duration: '45 Days',
  ),
];

/* ---------------- UI PAGE ---------------- */

class CoursePage extends StatelessWidget {
  const CoursePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        title: const Text('Courses'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: courses.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 cards per row
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            return courseCard(courses[index]);
          },
        ),
      ),
    );
  }

  Widget courseCard(Course course) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Image Section
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            child: Image.asset(
              course.image,
              height: 110,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 8),

          /// Course Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              course.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),

          const SizedBox(height: 6),

          /// Batch & Duration Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                const Icon(Icons.groups, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text(course.batch, style: const TextStyle(fontSize: 12)),
                const SizedBox(width: 10),
                const Icon(Icons.schedule, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text(course.duration, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),

          const Spacer(),

          /// Details Button
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xffF1F2F6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Text(
                "বিস্তারিত দেখি →",
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
