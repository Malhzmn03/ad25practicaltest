import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'digital_id.dart';

class StudentListPage extends StatefulWidget {
  const StudentListPage({super.key});

  @override
  State<StudentListPage> createState() => _StudentListPageState();
}

class _StudentListPageState extends State<StudentListPage> {
  final List<Map<String, String>> students = [
    {
      'name': 'Muhammad Akmal Bin Hazman',
      'description': 'DFI2401013',
      'email': 'akmalhazman03@gmail.com',
      'phone': '011-69192094',
      'advisor': 'Mrs Zainatul Yushaniza',
      'image': 'https://avatar.iran.liara.run/public/boy?username=Akmal'
    },
    {
      'name': 'Muhammad Faris Bin Mohd Sabri',
      'description': 'DFI2401018',
      'email': 'farissabri05@gmail.com',
      'phone': '0116017496',
      'advisor': 'Mrs Nur Akmal',
      'image': 'https://avatar.iran.liara.run/public/boy?username=Sabri'
    },
    {
      'name': 'Muhammad Arif Safwan',
      'description': 'DFI2401015',
      'email': 'arifsafwaned@gmail.com',
      'phone': '0117946130',
      'advisor': 'Mr Hafif',
      'image': 'https://avatar.iran.liara.run/public/boy?username=Safwan'
    },
    {
      'name': 'Zaynul Zayd Bin Zainul Iqbal',
      'description': 'DFI2401010',
      'email': 'zayd@gmail.com',
      'phone': '0179631470',
      'advisor': 'Mr Esta',
      'image': 'https://avatar.iran.liara.run/public/boy?username=Zaynul'
    },
    {
      'name': 'Muhammad Hamzah',
      'description': 'DFI2401017',
      'email': 'mhamzah@gmail.com',
      'phone': '0183311779',
      'advisor': 'Mr Habilillah',
      'image': 'https://avatar.iran.liara.run/public/boy?username=Hamzah'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF312C51), Color(0xFF48426D)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: Text(
                  'Student List',
                  style: GoogleFonts.montserrat(
                    textStyle: const TextStyle(
                      color: Color(0xFFF0C38E),
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      shadows: [
                        Shadow(
                          color: Colors.black45,
                          blurRadius: 8,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: students.length,
                  itemBuilder: (context, index) {
                    final student = students[index];

                    return TweenAnimationBuilder(
                      tween: Tween<double>(begin: 0, end: 1),
                      duration: Duration(milliseconds: 400 + (index * 100)),
                      builder: (context, value, child) {
                        return Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(0, (1 - value) * 20),
                            child: child,
                          ),
                        );
                      },
                      child: Card(
                        color: const Color(0xFFF0C38E),
                        margin: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                        shadowColor: Colors.black54,
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              student['image']!,
                              width: 55,
                              height: 55,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(
                            student['name'] ?? '',
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 17,
                                color: Color(0xFF312C51),
                              ),
                            ),
                          ),
                          subtitle: Text(
                            student['description'] ?? '',
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF312C51),
                              ),
                            ),
                          ),
                          trailing: const Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Color(0xFF312C51),
                            size: 20,
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DigitalIDPage(
                                  name: student['name'] ?? '',
                                  id: student['description'] ?? '',
                                  email: student['email'] ?? '',
                                  phone: student['phone'] ?? '',
                                  advisor: student['advisor'] ?? '',
                                  image: student['image'] ?? '',
                                ),
                              ),
                            );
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
