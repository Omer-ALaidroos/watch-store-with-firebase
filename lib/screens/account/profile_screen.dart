import 'package:flutter/material.dart';
import 'package:watchstore/core/style/app_colors.dart';
import 'package:watchstore/core/style/app_styles.dart';
import 'package:watchstore/core/widgets/primay_button_widget.dart';
import 'package:watchstore/screens/auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Profile",
        style: AppStyles.primaryHeadLinesStyle
        ),
        
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: AppColors.blackColor,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Profile Header Section
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: AppColors.primaryColor.withOpacity(0.1),
                      child: Icon(Icons.person, size: 50, color: AppColors.primaryColor),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text("John Doe", style: AppStyles.primaryHeadLinesStyle.copyWith(fontSize: 24)),
              Text("johndoe@example.com", style: AppStyles.subtitlesStyles),
              
              const SizedBox(height: 32),
              
              // Details Section
              _buildInfoItem(
                icon: Icons.person_outline,
                title: "Full Name",
                value: "John Doe",
              ),
              _buildInfoItem(
                icon: Icons.email_outlined,
                title: "Email",
                value: "johndoe@example.com",
              ),
              _buildInfoItem(
                icon: Icons.phone_outlined,
                title: "Phone",
                value: "+1 234 567 890",
              ),
              _buildInfoItem(
                icon: Icons.location_on_outlined,
                title: "Address",
                value: "123 Street Name, City, Country",
              ),
              
              const SizedBox(height: 40),
              
              // Logout Button
              PrimayButtonWidget(
                buttonText: "Logout",
                buttonColor: Colors.red.shade50,
                textColor: Colors.red,
                icon: const Icon(Icons.logout, color: Colors.red, size: 20),
                onPress: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                    (route) => false,
                  );
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem({required IconData icon, required String title, required String value}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xffF7F8F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primaryColor, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppStyles.grey12MediumStyle),
                const SizedBox(height: 2),
                Text(value, style: AppStyles.black16w500Style),
              ],
            ),
          ),
        ],
      ),
    );
  }
}