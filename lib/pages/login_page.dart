import 'package:flutter/material.dart';
import 'package:pas_mobile/controllers/login_controller.dart';
import 'package:pas_mobile/component/custom_textfield.dart';
import 'package:pas_mobile/component/custom_button.dart';
import 'package:pas_mobile/component/custom_textview.dart';
import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [

              const SizedBox(height: 60),

              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: const Color(0xFF0064E0),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.restaurant_menu,
                  size: 45,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 24),

              const CustomText(
                text: "Selamat Datang",
                fontSize: 26,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),

              const SizedBox(height: 8),

              const CustomText(
                text: "Silakan login untuk melanjutkan",
                fontSize: 14,
                color: Colors.grey,
              ),

              const SizedBox(height: 40),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const CustomText(
                      text: "Username",
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 8),

                    CustomTextField(
                      myHint: "Masukkan Username",
                      txtcontroller: controller.txtUsername,
                    ),

                    const SizedBox(height: 20),

                    const CustomText(
                      text: "Password",
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 8),

                    CustomTextField(
                      myHint: "Masukkan Password",
                      txtcontroller: controller.txtPassword,
                      obscureText: true,
                    ),

                    const SizedBox(height: 28),

                    Obx(() => controller.isLoading.value
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: Color(0xFF0064E0),
                            ),
                          )
                        : CustumeButton(
                            text: "Login",
                            fontSize: 16,
                            textColor: Colors.white,
                            backgroundColor: const Color(0xFF0064E0),
                            width: double.infinity,
                            height: 50,
                            borderRadius: 12,
                            onPressed: () {
                              controller.login();
                            },
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}