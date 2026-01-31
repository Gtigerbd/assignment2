import 'package:flutter/material.dart';

class CourseDetails extends StatelessWidget {
  const CourseDetails({super.key});

  @override
  Widget build(BuildContext context) {
    //var _mediaQuery =MediaQuery.of(context);
    final List<Map<String, String>> courses = [
      {
        'title': 'Full Stack Web Development with JavaScript (MERN)',
        "batch": " ব্যাচ ১১",
        "seats": "৬ সিট বাকি ",
        "days": "৬ দিন বাকি ",
        "image":
        "https://cdn.ostad.app/course/cover/2025-12-08T14-25-01.527Z-Course-Thumbnail-12.jpg",
      },
      {
        'title': 'Full Stack Web Development with python,Django & React',
        "batch": "ব্যাচ ৬ ",
        "seats": "৮৬ সিট বাকি ",
        "days": " ৪০ দিন বাকি",
        "image":
        "https://cdn.ostad.app/course/photo/2025-12-08T14-31-25.696Z-Full-Stack-Web-Development-with-Python,-Django-&-React.jpg",
      },
      {
        'title': 'Full Stack Web Development with ASP.Net Core',
        "batch": "ব্যাচ ৭ ",
        "seats": "৭৫ সিট বাকি ",
        "days": "৩৯ দিন বাকি ",
        "image":
        "https://cdn.ostad.app/course/photo/2025-07-24T07-05-54.533Z-6.jpg",
      },
      {
        'title': 'SQA:Manual & Automated Testing',
        "batch": "ব্যাচ ১৩ ",
        "seats": " ৬৫ সিট বাকি",
        "days": "৪১ দিন বাকি ",
        "image":
        "https://cdn.ostad.app/course/photo/2024-12-18T15-24-44.114Z-Untitled-1%20(21).jpg",

      }
    ];
    return Scaffold(
      
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.white,
        body: SafeArea(
          child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio:0.8,
              ),
              itemCount: courses.length,
              itemBuilder: (context, index) {
                return CourseCard(course: courses[index]);
              }),
        ));
  }
}

class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.course});

  final Map<String, String> course;

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              spreadRadius: 1,
              //blurRadius: 5,
              //offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Expanded(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              //mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                  child: Image.network(
                    course['image']!,
                    height: 120,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                        ),
                        Wrap(
                          spacing: 4.0,
                          runSpacing: 4.0,
                          children: [
                            _buildBadge(course['batch']!),
                            _buildBadge(course['seats']!,
                                icon: Icons.people_outline),
                            _buildBadge(course['days']!, icon: Icons.access_time),
                          ],
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Text(
                            course['title']!,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20),
                             maxLines:3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                       const SizedBox(
                         height: 30,
                        ),

                           ElevatedButton(onPressed: (){},
                               style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                         )

                          ),
                               child:Row(
                             mainAxisAlignment: MainAxisAlignment.center,
                             children: [
                               Text("বিস্তারিত দেখি ", style: TextStyle(fontSize: 12)),
                               Icon(Icons.arrow_forward, size: 14),
                             ]
                           ))
          
                      ],
                    ),
                  ),
                )
              ]),
        ));
  }

  Widget _buildBadge(String text, {IconData? icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12),
            const SizedBox(width: 4),
          ],
          Text(text, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }
}
