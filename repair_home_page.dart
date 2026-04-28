import 'package:flutter/material.dart';
import 'issue_card.dart';

class RepairHomePage extends StatelessWidget {
  const RepairHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔍 Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "Search for Device...",
                icon: Icon(Icons.search),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // 🔵 Banner
          Container(
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [Colors.blue.shade800, Colors.blue],
              ),
            ),
            child: const Center(
              child: Text(
                "Get AMC & Insurance Services",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "What's wrong with your phone?",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            "Select all that apply",
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),

          const SizedBox(height: 15),

          // 🧩 Grid of Issues (3x3 for first 9 items)
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: const [
              IssueCard(icon: Icons.phone_android, title: "Screen (LCD)"),
              IssueCard(icon: Icons.battery_alert, title: "Battery"),
              IssueCard(icon: Icons.power, title: "Charging Jack"),
              IssueCard(icon: Icons.smartphone_outlined, title: "Back Panel"),
              IssueCard(icon: Icons.camera_front, title: "Front Camera"),
              IssueCard(icon: Icons.camera_alt, title: "Back Camera"),
              IssueCard(icon: Icons.water_drop, title: "Water Damage"),
              IssueCard(icon: Icons.phone_disabled, title: "Dead Phone"),
              IssueCard(icon: Icons.volume_up, title: "Audio"),
            ],
          ),
          const SizedBox(height: 10),

          // --- Motherboard and Cleaning Section (Matching your image) ---
          Row(
            children: [
              // Motherboard Inspection Card
              Expanded(
                flex: 1,
                child: Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE3F2FD), width: 2),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.manage_search, size: 45, color: Color(0xFF246BFD)),
                      const SizedBox(height: 8),
                      const Text(
                        "Motherboard\nInspection",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Mobile Cleaning Service Card
              Expanded(
                flex: 2,
                child: Container(
                  height: 120,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE3F2FD), width: 2),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.sanitizer_outlined, size: 50, color: Color(0xFF246BFD)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Mobile Cleaning\nService",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              "Mobile Cleaning Service",
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          // --- TOP BRANDS SECTION ---
          const Text(
            "Top Brands",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF424242)),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE3F2FD).withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: [
                _buildBrandLogo("Apple"),
                _buildBrandLogo("Mi"),
                _buildBrandLogo("Samsung"),
                _buildBrandLogo("Vivo"),
                _buildBrandLogo("Nothing"),
                _buildBrandLogo("OnePlus"),
                _buildBrandLogo("Oppo"),
                _buildBrandLogo("Realme"),
                _buildBrandLogo("Motorola"),
                _buildBrandLogo("Nokia"),
                _buildBrandLogo("Honor"),
                _buildBrandLogo("Asus"),
                _buildBrandLogo("Infinix"),
                _buildBrandLogo("iQOO"),
                _buildBrandLogo("Google"),
                _buildBrandLogo("Poco"),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // --- PROCESS STEPS SECTION ---
          Row(
            children: [
              Expanded(
                child: _buildProcessStep(
                  "1",
                  "Check Price",
                  "Select your device that needs to be repaired. Get best Pricing.",
                  Icons.mobile_friendly,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildProcessStep(
                  "2",
                  "Schedule Service",
                  "Book a free technician visit at your home or work at a time slot that best suits your convenience.",
                  Icons.calendar_month,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildWideProcessStep(
            "3",
            "Get Device Repaired",
            "Our super-skilled technician will be there and make it as good as new.",
            Icons.build_circle,
          ),

          const SizedBox(height: 32),

          // --- FAQs SECTION ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "FAQs",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF424242)),
              ),
              TextButton(
                onPressed: () {},
                child: const Text("Load More FAQs", style: TextStyle(color: Colors.cyan, fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildFAQTile("What type of Mobile Phone repair does MakeMyMobile Offer?"),
          _buildFAQTile("Does MakeMyMobile use genuine parts for repair?"),
          _buildFAQTile("Can I get my mobile phone repaired online?"),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildBrandLogo(String brandName) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Center(
        child: Text(
          brandName,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
        ),
      ),
    );
  }

  Widget _buildProcessStep(String number, String title, String description, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF246BFD).withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Icon(icon, color: const Color(0xFF246BFD), size: 40)),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Color(0xFF246BFD),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  number,
                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _buildWideProcessStep(String number, String title, String description, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF246BFD).withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF246BFD), size: 50),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Color(0xFF246BFD),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        number,
                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQTile(String question) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black87),
        ),
        trailing: const Icon(Icons.keyboard_arrow_down, size: 20),
        children: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              "Placeholder answer for the FAQ question above.",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
