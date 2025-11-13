import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DigitalIDPage extends StatelessWidget {
  final String name;
  final String id;
  final String email;
  final String phone;
  final String advisor;
  final String image;

  const DigitalIDPage({
    super.key,
    required this.name,
    required this.id,
    required this.email,
    required this.phone,
    required this.advisor,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF48426D),
      appBar: AppBar(
        title: Text(
          'Digital ID Card',
          style: GoogleFonts.montserrat(
            color: const Color(0xFFF0C38E),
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
        centerTitle: true,
        backgroundColor: const Color(0xFF312C51),
        elevation: 0,
      ),
      body: Center(
        child: Container(
          width: 380,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: const Color(0xFFF0C38E),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(2, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(60),
                  child: Image.network(
                    image,
                    width: 110,
                    height: 110,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Center(
                child: Column(
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.montserrat(
                        fontSize: 24,
                        color: const Color(0xFF312C51),
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.1,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      id,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: const Color(0xFF6E6780),
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const Divider(
                color: Color(0xFF312C51),
                height: 30,
                thickness: 1,
                indent: 20,
                endIndent: 20,
              ),
              const SizedBox(height: 12),

              buildInfoRow(Icons.email_outlined, "Email", email),
              const SizedBox(height: 18),
              buildInfoRow(Icons.phone_android, "Phone", phone),
              const SizedBox(height: 18),
              buildInfoRow(Icons.school_outlined, "Advisor", advisor),
              const SizedBox(height: 25),

              Center(
                child: Text(
                  "Assessment 2 - Mobile Apps",
                  style: GoogleFonts.montserrat(
                    fontSize: 14,
                    color: Colors.grey[700],
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: const Color(0xFF312C51), size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.montserrat(
                  fontSize: 14,
                  color: const Color(0xFF6E6780),
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                value,
                style: GoogleFonts.montserrat(
                  fontSize: 17,
                  color: const Color(0xFF312C51),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
