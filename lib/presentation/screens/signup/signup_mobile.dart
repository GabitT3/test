import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

class SignupMobilePage extends StatefulWidget {
  const SignupMobilePage({super.key});

  @override
  State<SignupMobilePage> createState() => _SignupMobilePageState();
}
 
class _SignupMobilePageState extends State<SignupMobilePage> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  int _verificationMethod = 0;
  PhoneNumber _phoneNumber = PhoneNumber(isoCode: 'CM'); // Cameroun par défaut

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    _nomController.dispose();
    _prenomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: const Alignment(0.0, 0.0), // Starts at the top center
              end: const Alignment(
                0.0,
                0.30,
              ), // Finishes quickly for a "Header" effect
              colors: [
                const Color(0xFF111CD6), // Navy Blue
                Colors.white, // Fades into clean white
              ],
            ),
          ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Text(
                'Inscription Mobile Money',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Image.asset('assets/images/04.png', height: 120),
                        ),
                        const SizedBox(height: 20),

                        const Text(
                          'Vérifiez votre compte avec votre numéro de téléphone ou email',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF0e0e26),
                          ),
                        ),

                        const SizedBox(height: 30),

                        Text(
                          'Numéro de téléphone',
                          style: TextStyle(
                            fontSize: 15,
                            color: const Color(0xFF0e0e26),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: InternationalPhoneNumberInput(
                            onInputChanged: (PhoneNumber number) {
                              _phoneNumber = number;
                            },
                            selectorConfig: const SelectorConfig(
                              selectorType: PhoneInputSelectorType.DROPDOWN,
                              showFlags: true,
                              setSelectorButtonAsPrefixIcon: true,
                            ),
                            ignoreBlank: false,
                            autoValidateMode: AutovalidateMode.disabled,
                            selectorTextStyle: const TextStyle(
                              color: Color(0xFF0e0e26),
                            ),
                            textFieldController: _phoneController,
                            formatInput: true,
                            keyboardType: TextInputType.numberWithOptions(
                              signed: true,
                              decimal: true,
                            ),
                            inputDecoration: InputDecoration(
                              hintText: 'Numéro de téléphone',
                              hintStyle: const TextStyle(color: Colors.grey),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
                        Text(
                          'Nom (optionnel)',
                          style: TextStyle(
                            fontSize: 15,
                            color: const Color(0xFF0e0e26),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _nomController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.grey[100],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            hintText: 'Votre nom',
                            hintStyle: const TextStyle(color: Colors.grey),
                          ),
                        ),

                        const SizedBox(height: 20),
                        Text(
                          'Prénom (optionnel)',
                          style: TextStyle(
                            fontSize: 15,
                            color: const Color(0xFF0e0e26),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _prenomController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.grey[100],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            hintText: 'Votre prénom',
                            hintStyle: const TextStyle(color: Colors.grey),
                          ),
                        ),

                        const SizedBox(height: 20),
                        Text(
                          'Email (optionnel)',
                          style: TextStyle(
                            fontSize: 15,
                            color: const Color(0xFF0e0e26),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.grey[100],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),
                        const Text(
                          'Recevoir le code de vérification par :',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0e0e26),
                          ),
                        ),

                        // Radio buttons styling
                        RadioListTile<int>(
                          value: 0,
                          groupValue: _verificationMethod,
                          onChanged: (value) {
                            setState(() {
                              _verificationMethod = value!;
                            });
                          },
                          activeColor: const Color(0xFFf71735),
                          title: const Text('SMS'),
                        ),
                        RadioListTile<int>(
                          value: 1,
                          groupValue: _verificationMethod,
                          onChanged: (value) {
                            setState(() {
                              _verificationMethod = value!;
                            });
                          },
                          activeColor: const Color(0xFFf71735),
                          title: const Text('Email'),
                        ),

                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              // Navigation logic
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0e0e26),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Suivant',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Icon(Icons.chevron_right),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Image.asset('assets/images/logo2.png', height: 40),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
