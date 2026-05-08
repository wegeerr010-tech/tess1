import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Workshop Kampus',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Poppins',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blueAccent,
        title: const Text(
          "Workshop Kampus",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // HEADER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Colors.blueAccent,
                      Colors.lightBlue,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [

                    Text(
                      "Hallo 👋",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Selamat Datang\nWahyu Gilang Ramadhan",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      "Temukan workshop terbaik untuk meningkatkan skill kamu 🚀",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Workshop Populer",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // CARD 1
              workshopCard(
                title: "Workshop Flutter UI Design",
                date: "12 Mei 2026",
                location: "Lab Komputer A",
                quota: "40 Peserta",
                icon: Icons.phone_android,
                color: Colors.blue,
              ),

              const SizedBox(height: 15),

              // CARD 2
              workshopCard(
                title: "Pelatihan Web Development",
                date: "18 Mei 2026",
                location: "Aula Kampus",
                quota: "60 Peserta",
                icon: Icons.web,
                color: Colors.orange,
              ),

              const SizedBox(height: 15),

              // CARD 3
              workshopCard(
                title: "Workshop UI/UX Design",
                date: "25 Mei 2026",
                location: "Ruang Multimedia",
                quota: "35 Peserta",
                icon: Icons.design_services,
                color: Colors.purple,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget workshopCard({
    required String title,
    required String date,
    required String location,
    required String quota,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              Container(
                padding: const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Icon(
                  icon,
                  color: color,
                  size: 30,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          infoRow(Icons.calendar_today, "Tanggal", date),
          const SizedBox(height: 10),

          infoRow(Icons.location_on, "Lokasi", location),
          const SizedBox(height: 10),

          infoRow(Icons.people, "Kuota", quota),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),

              onPressed: () {},

              child: const Text(
                "Daftar Sekarang",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget infoRow(IconData icon, String title, String value) {
    return Row(
      children: [

        Icon(
          icon,
          size: 20,
          color: Colors.grey[700],
        ),

        const SizedBox(width: 10),

        Text(
          "$title : ",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(value),
      ],
    );
  }
}