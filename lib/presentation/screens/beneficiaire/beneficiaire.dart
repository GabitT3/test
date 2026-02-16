import 'package:flutter/material.dart';
import 'package:first_trust/presentation/widgets/appbar.dart';
import 'package:first_trust/presentation/widgets/drawer.dart';

class BeneficiairePage extends StatefulWidget {
  const BeneficiairePage({super.key});

  @override
  State<BeneficiairePage> createState() => _BeneficiairePageState();
}

class _BeneficiairePageState extends State<BeneficiairePage> {
  // Liste des bénéficiaires existants
  final List<Map<String, dynamic>> _beneficiaires = [
    {
      'id': '1',
      'nom': 'Dupont',
      'prenom': 'Farel',
      'nomComplet': 'Farel Dupont',
      'email': 'Farel.dupont@email.com',
      'telephone': '+237 677 89 45 12',
      'compte': 'FR76 3000 4006 1700 0007 4879',
      'banque': 'Banque Nationale',
      'dateAjout': '10 Jan 2024',
      'avatar': 'JD',
      'color': const Color(0xFF4299e1),
    },
    {
      'id': '2',
      'nom': 'Martin',
      'prenom': 'Dave',
      'nomComplet': 'Dave Martin',
      'email': 'Dave.martin@email.com',
      'telephone': '+237 694 23 56 78',
      'compte': 'FR76 3000 4006 1700 0008 5890',
      'banque': 'Crédit Mutuel',
      'dateAjout': '15 Jan 2024',
      'avatar': 'MM',
      'color': const Color(0xFF38a169),
    },
    {
      'id': '3',
      'nom': 'gabi',
      'prenom': 'Boum',
      'nomComplet': 'Boum Gabi',
      'email': 'gabi.Boum@email.com',
      'telephone': '+237 655 12 34 56',
      'compte': 'FR76 3000 4006 1700 0009 6901',
      'banque': 'Société Générale',
      'dateAjout': '20 Jan 2024',
      'avatar': 'PB',
      'color': const Color(0xFFed8936),
    },
  ];

  // Contrôleurs pour le formulaire
  final TextEditingController _nomCompletController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _telephoneController = TextEditingController();
  final TextEditingController _banqueController = TextEditingController();
  final TextEditingController _compteController = TextEditingController();

  @override
  void dispose() {
    _nomCompletController.dispose();
    _emailController.dispose();
    _telephoneController.dispose();
    _banqueController.dispose();
    _compteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: const Alignment(0.0, 0.0),
            end: const Alignment(0.0, 0.30),
            colors: [const Color(0xFF8C1D6B), const Color(0xFFAA4B8D)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header avec AppBar personnalisée
              Builder(
                builder: (BuildContext context) {
                  return CustomAppBar(
                    onMenuPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                    onNotificationPressed: () {
                      // Logique notifications
                    },
                  );
                },
              ),

              // Contenu principal
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Titre et sous-titre
                      const Text(
                        'Mes bénéficiaires',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${_beneficiaires.length} bénéficiaire${_beneficiaires.length > 1 ? 's' : ''} enregistré${_beneficiaires.length > 1 ? 's' : ''}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Liste des bénéficiaires
                      ..._beneficiaires.map(
                        (beneficiaire) => _buildBeneficiaireCard(beneficiaire),
                      ),

                      const SizedBox(height: 20),

                      // Bouton ajouter bénéficiaire
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            _showBeneficiaireFormDialog();
                          },
                          icon: const Icon(Icons.add),
                          label: const Text(
                            'Ajouter un bénéficiaire',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF111CD6),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBeneficiaireCard(Map<String, dynamic> beneficiaire) {
    return GestureDetector(
      onTap: () {
        _showBeneficiaireDetails(beneficiaire);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: const Color(0xFFe2e8f0), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: beneficiaire['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  beneficiaire['avatar'],
                  style: TextStyle(
                    color: beneficiaire['color'],
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 15),

            // Informations
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${beneficiaire['prenom']} ${beneficiaire['nom']}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2d3748),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    beneficiaire['banque'],
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF718096),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    beneficiaire['compte'].replaceRange(
                      0,
                      beneficiaire['compte'].length - 4,
                      '*' * (beneficiaire['compte'].length - 4),
                    ),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF718096),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            // Icône de navigation
            const Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: Color(0xFF718096),
            ),
          ],
        ),
      ),
    );
  }

  void _showBeneficiaireDetails(Map<String, dynamic> beneficiaire) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Détails du bénéficiaire',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2d3748),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Informations
              _buildDetailItem(
                'Nom complet',
                '${beneficiaire['prenom']} ${beneficiaire['nom']}',
                Icons.person,
              ),
              _buildDetailItem('Email', beneficiaire['email'], Icons.email),
              _buildDetailItem(
                'Téléphone',
                beneficiaire['telephone'],
                Icons.phone,
              ),
              _buildDetailItem(
                'Banque',
                beneficiaire['banque'],
                Icons.account_balance,
              ),
              _buildDetailItem(
                'Compte',
                beneficiaire['compte'],
                Icons.credit_card,
              ),
              _buildDetailItem(
                'Date d\'ajout',
                beneficiaire['dateAjout'],
                Icons.calendar_today,
              ),

              const SizedBox(height: 20),

              // Boutons d'action
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _showDeleteDialog(beneficiaire);
                      },
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Supprimer'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red[600],
                        side: BorderSide(color: Colors.red[600]!),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _showBeneficiaireFormDialog(
                          beneficiaireToEdit: beneficiaire,
                        );
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text('Modifier'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF111CD6),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF111CD6).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFF111CD6), size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF718096),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2d3748),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showBeneficiaireFormDialog({Map<String, dynamic>? beneficiaireToEdit}) {
    final bool isEditing = beneficiaireToEdit != null;
    
    // Pré-remplir les champs si on modifie
    if (isEditing) {
      _nomCompletController.text = beneficiaireToEdit['nomComplet'] ?? 
          '${beneficiaireToEdit['prenom']} ${beneficiaireToEdit['nom']}';
      _emailController.text = beneficiaireToEdit['email'] ?? '';
      _telephoneController.text = beneficiaireToEdit['telephone'] ?? '';
      _banqueController.text = beneficiaireToEdit['banque'] ?? '';
      _compteController.text = beneficiaireToEdit['compte'] ?? '';
    } else {
      // Vider les champs pour un nouveau bénéficiaire
      _nomCompletController.clear();
      _emailController.clear();
      _telephoneController.clear();
      _banqueController.clear();
      _compteController.clear();
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Titre
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isEditing ? 'Modifier le bénéficiaire' : 'Ajouter un bénéficiaire',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2d3748),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Formulaire
                  _buildTextField(
                    controller: _nomCompletController,
                    label: 'Nom complet',
                    icon: Icons.person,
                    hint: 'Ex: Jean Dupont',
                  ),
                  const SizedBox(height: 16),

                  _buildTextField(
                    controller: _emailController,
                    label: 'Email',
                    icon: Icons.email,
                    hint: 'exemple@email.com',
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),

                  _buildTextField(
                    controller: _telephoneController,
                    label: 'Téléphone',
                    icon: Icons.phone,
                    hint: '+237 6XX XX XX XX',
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),

                  _buildTextField(
                    controller: _banqueController,
                    label: 'Banque',
                    icon: Icons.account_balance,
                    hint: 'Ex: Banque Nationale',
                  ),
                  const SizedBox(height: 16),

                  _buildTextField(
                    controller: _compteController,
                    label: 'Numéro de compte',
                    icon: Icons.credit_card,
                    hint: 'FR76 XXXX XXXX XXXX XXXX XXXX',
                  ),
                  const SizedBox(height: 24),

                  // Boutons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF718096),
                            side: const BorderSide(color: Color(0xFFe2e8f0)),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Annuler'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            _saveBeneficiaire(beneficiaireToEdit);
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF111CD6),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(isEditing ? 'Modifier' : 'Ajouter'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hint,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2d3748),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFFa0aec0)),
            prefixIcon: Icon(icon, color: const Color(0xFF111CD6)),
            filled: true,
            fillColor: const Color(0xFFf7fafc),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFe2e8f0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFe2e8f0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF111CD6), width: 2),
            ),
          ),
        ),
      ],
    );
  }

  void _saveBeneficiaire(Map<String, dynamic>? beneficiaireToEdit) {
    if (_nomCompletController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _telephoneController.text.isEmpty ||
        _banqueController.text.isEmpty ||
        _compteController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Veuillez remplir tous les champs'),
          backgroundColor: Colors.orange[600],
        ),
      );
      return;
    }

    setState(() {
      if (beneficiaireToEdit != null) {
        // Modification
        final index = _beneficiaires.indexWhere(
          (b) => b['id'] == beneficiaireToEdit['id'],
        );
        if (index != -1) {
          final names = _nomCompletController.text.split(' ');
          _beneficiaires[index] = {
            ..._beneficiaires[index],
            'nomComplet': _nomCompletController.text,
            'prenom': names.first,
            'nom': names.length > 1 ? names.sublist(1).join(' ') : '',
            'email': _emailController.text,
            'telephone': _telephoneController.text,
            'banque': _banqueController.text,
            'compte': _compteController.text,
          };
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Bénéficiaire modifié avec succès'),
            backgroundColor: Colors.green[600],
          ),
        );
      } else {
        // Ajout
        final names = _nomCompletController.text.split(' ');
        final newBeneficiaire = {
          'id': DateTime.now().millisecondsSinceEpoch.toString(),
          'nomComplet': _nomCompletController.text,
          'prenom': names.first,
          'nom': names.length > 1 ? names.sublist(1).join(' ') : '',
          'email': _emailController.text,
          'telephone': _telephoneController.text,
          'compte': _compteController.text,
          'banque': _banqueController.text,
          'dateAjout': DateTime.now().toString().substring(0, 10),
          'avatar': names.first[0].toUpperCase() + 
                   (names.length > 1 ? names[1][0].toUpperCase() : ''),
          'color': const Color(0xFF4299e1),
        };
        _beneficiaires.add(newBeneficiaire);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Bénéficiaire ajouté avec succès'),
            backgroundColor: Colors.green[600],
          ),
        );
      }
    });
  }

  void _showDeleteDialog(Map<String, dynamic> beneficiaire) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Icon(Icons.warning_outlined, color: Colors.red, size: 28),
              SizedBox(width: 10),
              Text('Confirmation'),
            ],
          ),
          content: Text(
            'Êtes-vous sûr de vouloir supprimer ${beneficiaire['prenom']} ${beneficiaire['nom']} de vos bénéficiaires ?',
            style: const TextStyle(color: Color(0xFF718096)),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _beneficiaires.removeWhere((b) => b['id'] == beneficiaire['id']);
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Bénéficiaire supprimé'),
                    backgroundColor: Colors.red[600],
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red[600]),
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );
  }
}