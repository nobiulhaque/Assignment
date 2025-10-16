import 'package:eduline_app/core/widgets/back_button.dart';
import 'package:eduline_app/core/widgets/cbtn1.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageSelectScreen extends StatefulWidget {
  const LanguageSelectScreen({super.key});

  @override
  State<LanguageSelectScreen> createState() => _LanguageSelectScreenState();
}

class _LanguageSelectScreenState extends State<LanguageSelectScreen> {
  String selectedLanguage = "English (US)";

  final List<Map<String, dynamic>> languages = [
    {"name": "English (US)", "flag": "🇺🇸"},
    {"name": "Indonesia", "flag": "🇮🇩"},
    {"name": "Afghanistan", "flag": "🇦🇫"},
    {"name": "Algeria", "flag": "🇩🇿"},
    {"name": "Malaysia", "flag": "🇲🇾"},
    {"name": "Arabic", "flag": "🇦🇪"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: CBackButton(),
              ),
              const SizedBox(height: 20),

              // Title
              const Text(
                "What is Your Mother Language",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  height: 1.3,
                ),
                textAlign: TextAlign.start,
              ),
              const SizedBox(height: 10),

              // Subtitle
              const Text(
                "Discover what is a podcast description and podcast summary.",
                style: TextStyle(fontSize: 17, color: Colors.grey, height: 1.5),
                textAlign: TextAlign.start,
              ),
              const SizedBox(height: 30),

              // Language Options
              Expanded(
                child: ListView.separated(
                  itemCount: languages.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final lang = languages[index];
                    final isSelected = lang["name"] == selectedLanguage;

                    return Container(
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: Colors.grey.withAlpha(50),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : [], // 👈 Only add shadow if selected
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Text(
                              lang["flag"],
                              style: const TextStyle(fontSize: 32),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                lang["name"],
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedLanguage = lang["name"];
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Colors.blue
                                      : Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(
                                    isSelected ? 25 : 12,
                                  ), // dynamic radius
                                  border: Border.all(
                                    color: isSelected
                                        ? Colors.blue
                                        : Colors.grey.shade300,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    if (isSelected)
                                      const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    if (isSelected) const SizedBox(width: 4),
                                    Text(
                                      isSelected ? "Selected" : "Select",
                                      style: TextStyle(
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.grey.shade700,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),

              // Continue Button
              CustomButton1(
                text: 'Continue',
                onPressed: () {
                  Get.toNamed('/api-intrigrate');
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
