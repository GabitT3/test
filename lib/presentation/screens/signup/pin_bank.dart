import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../widgets/loading_overlay.dart';

class PinBankPage extends StatefulWidget {
  const PinBankPage({super.key});

  @override
  State<PinBankPage> createState() => _PinBankPageState();
}

class _PinBankPageState extends State<PinBankPage> {
  bool _isLoading = false;
  final _pinController = TextEditingController();
  final _focusNode = FocusNode();
  final int _pinLength = 4;

  @override
  void dispose() {
    _pinController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handlePinSubmit() {
    if (_pinController.text.length == _pinLength) {
      setState(() => _isLoading = true);
      // Simuler un délai de traitement
      Future.delayed(const Duration(seconds: 2), () {
        setState(() => _isLoading = false);
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/login_bank',
          (route) => false, // Supprime toutes les routes précédentes
        );
      });
    }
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
          child: LoadingOverlay(
            isLoading: _isLoading,
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Text(
                  'Créer votre PIN',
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
                    width:
                        MediaQuery.of(context).size.width *
                        0.9, // Largeur réduite
                    constraints: const BoxConstraints(
                      maxHeight: 200, // Hauteur maximale fixée
                    ),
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
                    child: Column(
                      mainAxisSize:
                          MainAxisSize.min, // Ajout pour réduire la taille
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Entrez votre code PIN',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0e0e26),
                          ),
                        ),
                        const SizedBox(height: 30),
                        // Champ de saisie caché
                        Opacity(
                          opacity: 0,
                          child: TextField(
                            controller: _pinController,
                            focusNode: _focusNode,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(_pinLength),
                            ],
                            onChanged: (value) {
                              setState(() {});
                              if (value.length == _pinLength) {
                                _handlePinSubmit();
                              }
                            },
                          ),
                        ),
                        // Affichage des points du PIN
                        GestureDetector(
                          onTap: () => _focusNode.requestFocus(),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              _pinLength,
                              (index) => Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color:
                                      index < _pinController.text.length
                                          ? const Color(0xFF0e0e26)
                                          : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child:
                                    index < _pinController.text.length
                                        ? const Center(
                                          child: Icon(
                                            Icons.circle,
                                            size: 12,
                                            color: Colors.white,
                                          ),
                                        )
                                        : null,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        // Bouton de validation
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed:
                                _pinController.text.length == _pinLength
                                    ? _handlePinSubmit
                                    : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0e0e26),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Valider',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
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
