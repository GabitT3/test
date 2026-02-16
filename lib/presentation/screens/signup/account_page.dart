import 'package:flutter/material.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  bool _agreedToTerms = false;
  bool? _hasReferralCode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF111CD6),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Création de compte',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Comment s\'inscrire sur First Trust:\n\n1. Entrez vos informations personnelles\n2. Créez un code secret\n3. Validez votre inscription',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0e0e26),
              ),
            ),
            const SizedBox(height: 16),
            _buildStepIndicator(),
            const SizedBox(height: 24),
            const Text(
              'Inscription et informations personnelles',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0e0e26),
              ),
            ),
            const SizedBox(height: 16),
            _buildInfoBox(),
            const SizedBox(height: 16),
            CheckboxListTile(
              title: const Text(
                'En cliquant sur "Définir votre numéro" vous acceptez nos conditions d\'utilisation',
                style: TextStyle(fontSize: 14),
              ),
              value: _agreedToTerms,
              onChanged: (bool? value) {
                setState(() {
                  _agreedToTerms = value ?? false;
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: const Color(0xFF0e0e26),
            ),
            const SizedBox(height: 16),
            const Text(
              'Avez-vous un code de parrainage ?',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<bool>(
                    title: const Text('Oui'),
                    value: true,
                    groupValue: _hasReferralCode,
                    onChanged: (bool? value) {
                      setState(() {
                        _hasReferralCode = value;
                      });
                    },
                    activeColor: const Color(0xFF0e0e26),
                  ),
                ),
                Expanded(
                  child: RadioListTile<bool>(
                    title: const Text('Non'),
                    value: false,
                    groupValue: _hasReferralCode,
                    onChanged: (bool? value) {
                      setState(() {
                        _hasReferralCode = value;
                      });
                    },
                    activeColor: const Color(0xFF0e0e26),
                  ),
                ),
              ],
            ),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                    _agreedToTerms
                        ? () => Navigator.pushNamed(context, '/signup_bank')
                        : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0e0e26),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text('Entrez votre numéro'),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Container(
      padding: const EdgeInsets.only(left: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Étape 1 - Actif
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF0e0e26),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF0e0e26), width: 2),
                ),
                child: const Center(
                  child: Text(
                    '1',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Inscription',
                style: TextStyle(
                  color: Color(0xFF0e0e26),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          // Ligne verticale
          Container(
            width: 2,
            height: 40,
            margin: const EdgeInsets.only(left: 19),
            color: Colors.grey[300],
          ),
          // Étape 2 - Inactif
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey, width: 2),
                ),
                child: const Center(
                  child: Text(
                    '2',
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Code Secret',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFf71735).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: const Color.fromARGB(255, 222, 6, 6)),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Pour ouvrir un compte First Trust, vous devez disposer d\'une pièce d\'identité camerounaise',
              style: TextStyle(color: Color(0xFF0e0e26), fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
