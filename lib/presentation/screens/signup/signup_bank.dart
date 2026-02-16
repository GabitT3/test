import 'package:flutter/material.dart';
import '../../widgets/loading_overlay.dart';

class SignupBankPage extends StatefulWidget {
  const SignupBankPage({super.key});

  @override
  State<SignupBankPage> createState() => _SignupBankPageState();
}

class _SignupBankPageState extends State<SignupBankPage> {
  final TextEditingController _codeClientController = TextEditingController();
  final TextEditingController _numeroCompteController = TextEditingController();
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _telephoneController = TextEditingController();
  final TextEditingController _codeSecretController = TextEditingController();
  final TextEditingController _confirmCodeController = TextEditingController();
  bool _obscureCode = true;
  bool _obscureConfirmCode = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _codeClientController.dispose();
    _numeroCompteController.dispose();
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    _telephoneController.dispose();
    _codeSecretController.dispose();
    _confirmCodeController.dispose();
    super.dispose();
  }

  Future<void> _handleSignup() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2)); // Simuler un délai
    setState(() => _isLoading = false);
    // ignore: use_build_context_synchronously
    Navigator.pushNamed(context, '/pin_bank');
  }

 

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: _isLoading,
      child: Scaffold(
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
                  'Inscription',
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
                          color: Colors.black.withAlpha(26),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Image.asset('assets/images/04.png', height: 120),
                          const SizedBox(height: 16),
                          const Text(
                            'Créez votre compte',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color:  Color(0xFF111CD6),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Champ Code client
                          TextField(
                            controller: _codeClientController,
                            decoration: InputDecoration(
                              hintText: 'Code client',
                              prefixIcon: const Icon(
                                Icons.person_pin,
                                color: Color(0xFF111CD6),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color.fromARGB(255, 71, 56, 116),
                                  width: 2,
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.grey[100],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Champ Numéro de compte
                          TextField(
                            controller: _numeroCompteController,
                            decoration: InputDecoration(
                              hintText: 'Numéro de compte',
                              prefixIcon: const Icon(
                                Icons.account_balance,
                                color: Color(0xFF111CD6),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color.fromARGB(255, 71, 56, 116),
                                  width: 2,
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.grey[100],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Champ Nom
                          TextField(
                            controller: _nomController,
                            decoration: InputDecoration(
                              hintText: 'Nom',
                              prefixIcon: const Icon(
                                Icons.person_outline,
                                color: Color(0xFF111CD6),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color.fromARGB(255, 71, 56, 116),
                                  width: 2,
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.grey[100],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Champ Prénom
                          TextField(
                            controller: _prenomController,
                            decoration: InputDecoration(
                              hintText: 'Prénom',
                              prefixIcon: const Icon(
                                Icons.person_outline,
                                color: Color(0xFF111CD6),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color.fromARGB(255, 71, 56, 116),
                                  width: 2,
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.grey[100],
                            ),
                          ),
                          const SizedBox(height: 16),

                           
                          // Champ Email
                          TextField(
                            controller: _emailController,
                            decoration: InputDecoration(
                              hintText: 'Email',
                              prefixIcon: const Icon(
                                Icons.email_outlined,
                                color: Color(0xFF111CD6),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color.fromARGB(255, 71, 56, 116),
                                  width: 2,
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.grey[100],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Champ Téléphone
                          TextField(
                            controller: _telephoneController,
                            decoration: InputDecoration(
                              hintText: 'Téléphone',
                              prefixIcon: const Icon(
                                Icons.phone_android_outlined,
                                color: Color(0xFF111CD6),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color.fromARGB(255, 71, 56, 116),
                                  width: 2,
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.grey[100],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Champ Code secret
                          TextField(
                            controller: _codeSecretController,
                            obscureText: _obscureCode,
                            decoration: InputDecoration(
                              hintText: 'Code secret',
                              prefixIcon: const Icon(
                                Icons.lock_outline,
                                color: Color(0xFF111CD6),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscureCode
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscureCode = !_obscureCode;
                                  });
                                },
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color.fromARGB(255, 71, 56, 116),
                                  width: 2,
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.grey[100],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Champ Confirmer le code secret
                          TextField(
                            controller: _confirmCodeController,
                            obscureText: _obscureConfirmCode,
                            decoration: InputDecoration(
                              hintText: 'Confirmer le code secret',
                              prefixIcon: const Icon(
                                Icons.lock_outline,
                                color: Color(0xFF111CD6),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscureConfirmCode
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscureConfirmCode = !_obscureConfirmCode;
                                  });
                                },
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color.fromARGB(255, 71, 56, 116),
                                  width: 2,
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.grey[100],
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Bouton d'inscription
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _handleSignup,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF111CD6),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Suivant',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Bouton d'inscription (remplace le TextButton)
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => Navigator.pop(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: const Color(0xFF111CD6),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  side: const BorderSide(
                                    color: Color(0xFF111CD6),
                                    width: 1,
                                  ),
                                ),
                                elevation: 0,
                              ),
                              child: const Text(
                                'Déjà inscrit ? Se connecter',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Logo en bas
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset('assets/images/logoc.jpeg', height: 40),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
