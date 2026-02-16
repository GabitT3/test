import 'package:flutter/material.dart';

class NewMandatairePage extends StatefulWidget {
  const NewMandatairePage({super.key});

  @override
  State<NewMandatairePage> createState() => _NewMandatairePageState();
}

class _NewMandatairePageState extends State<NewMandatairePage> {
  int _currentStep = 0;
  final _formKey = GlobalKey<FormState>();

  // Étape 1 - Informations du mandataire
  late TextEditingController _nomController;
  late TextEditingController _prenomController;
  late TextEditingController _emailController;
  late TextEditingController _telephoneController;

  // Étape 2 - Sélection des comptes
  final List<Map<String, dynamic>> _availableAccounts = [
    {
      'id': '50196370010001108',
      'type': 'Compte Courant',
      'solde': '404 076 379 FCFA',
      'icon': Icons.account_balance,
      'color': const Color.fromARGB(255, 124, 24, 106),
      'selected': false,
    },
    {
      'id': '50196370010001109',
      'type': 'Compte Épargne',
      'solde': '125 000 000 FCFA',
      'icon': Icons.savings,
      'color': const Color(0xFF38a169),
      'selected': false,
    },
    {
      'id': '50196370010001110',
      'type': 'Compte Entreprise',
      'solde': '75 500 000 FCFA',
      'icon': Icons.business,
      'color': const Color(0xFFed8936),
      'selected': false,
    },
  ];

  // Étape 3 - Sélection des droits
  final List<Map<String, dynamic>> _availableRights = [
    {
      'id': 'virement',
      'title': 'Virements',
      'description': 'Effectuer des virements bancaires',
      'icon': Icons.swap_horiz,
      'color': const Color(0xFFed8936),
      'selected': false,
    },
    {
      'id': 'paiement',
      'title': 'Paiements',
      'description': 'Effectuer des paiements et achats',
      'icon': Icons.payment,
      'color': const Color(0xFF38a169),
      'selected': false,
    },
    {
      'id': 'micro_credit',
      'title': 'Micro-crédit',
      'description': 'Demander et gérer des micro-crédits',
      'icon': Icons.attach_money,
      'color': const Color(0xFF2496ED),
      'selected': false,
    },
    {
      'id': 'releve',
      'title': 'Relevés',
      'description': 'Consulter les relevés bancaires',
      'icon': Icons.receipt_long,
      'color': const Color(0xFF4299e1),
      'selected': false,
    },
    {
      'id': 'consultation',
      'title': 'Consultation',
      'description': 'Consulter les soldes et transactions',
      'icon': Icons.visibility,
      'color': const Color(0xFF9f7aea),
      'selected': false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController();
    _prenomController = TextEditingController();
    _emailController = TextEditingController();
    _telephoneController = TextEditingController();
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    _telephoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
       decoration: BoxDecoration(
         gradient: LinearGradient(
            begin: const Alignment(0.0, 0.0), 
            end: const Alignment(
              0.0,
              0.30,
            ), 
            colors: [
              const Color(0xFF8C1D6B),
              const Color.fromARGB(255, 132, 88, 119), 
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildStepIndicator(),
              Expanded(
                child: _buildStepContent(),
              ),
              _buildNavigationButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 10),
          const Text(
            'Nouveau mandataire',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildStepCircle(0, 'Infos'),
          _buildStepLine(0),
          _buildStepCircle(1, 'Comptes'),
          _buildStepLine(1),
          _buildStepCircle(2, 'Droits'),
        ],
      ),
    );
  }

  Widget _buildStepCircle(int step, String label) {
    bool isActive = _currentStep == step;
    bool isCompleted = _currentStep > step;

    return Expanded(
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isCompleted
                  ? const Color(0xFF38a169)
                  : isActive
                      ? const Color.fromARGB(255, 193, 74, 125)
                      : const Color(0xFFe2e8f0),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: isCompleted
                  ? const Icon(Icons.check, color: Colors.white, size: 20)
                  : Text(
                      '${step + 1}',
                      style: TextStyle(
                        color: isActive ? Colors.white : const Color(0xFF718096),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              color: isActive
                  ? const Color.fromARGB(255, 193, 74, 125)
                  : const Color(0xFF718096),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepLine(int step) {
    bool isCompleted = _currentStep > step;

    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.only(bottom: 20),
        color: isCompleted ? const Color(0xFF38a169) : const Color(0xFFe2e8f0),
      ),
    );
  }

  Widget _buildStepContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: _getStepContent(),
      ),
    );
  }

  Widget _getStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildStep1();
      case 1:
        return _buildStep2();
      case 2:
        return _buildStep3();
      default:
        return _buildStep1();
    }
  }

  // ÉTAPE 1 - INFORMATIONS DU MANDATAIRE
  Widget _buildStep1() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Informations du mandataire',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2d3748),
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Renseignez les informations personnelles du mandataire',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF718096),
            ),
          ),
          const SizedBox(height: 25),
          _buildLabel('Nom *'),
          _buildTextField(
            controller: _nomController,
            hint: 'Entrez le nom',
            icon: Icons.person_outline,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Le nom est requis';
              }
              if (value.length < 2) {
                return 'Le nom doit contenir au moins 2 caractères';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildLabel('Prénom *'),
          _buildTextField(
            controller: _prenomController,
            hint: 'Entrez le prénom',
            icon: Icons.person,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Le prénom est requis';
              }
              if (value.length < 2) {
                return 'Le prénom doit contenir au moins 2 caractères';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildLabel('Email *'),
          _buildTextField(
            controller: _emailController,
            hint: 'exemple@email.com',
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'L\'email est requis';
              }
              final emailRegex = RegExp(
                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
              );
              if (!emailRegex.hasMatch(value)) {
                return 'Email invalide';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildLabel('Téléphone *'),
          _buildTextField(
            controller: _telephoneController,
            hint: '+237 6XX XX XX XX',
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Le téléphone est requis';
              }
              if (value.length < 9) {
                return 'Numéro de téléphone invalide';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  // ÉTAPE 2 - SÉLECTION DES COMPTES
  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sélection des comptes',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2d3748),
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          'Choisissez les comptes accessibles par le mandataire',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF718096),
          ),
        ),
        const SizedBox(height: 25),
        ..._availableAccounts.map((account) => _buildAccountCard(account)),
        if (_getSelectedAccountsCount() == 0)
          Container(
            margin: const EdgeInsets.only(top: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFfff5f5),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFfed7d7)),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Color(0xFFe53e3e), size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Sélectionnez au moins un compte',
                    style: TextStyle(
                      color: Color(0xFFe53e3e),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildAccountCard(Map<String, dynamic> account) {
    return GestureDetector(
      onTap: () {
        setState(() {
          account['selected'] = !account['selected'];
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: account['selected']
              ? const Color.fromARGB(255, 193, 74, 125).withOpacity(0.05)
              : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: account['selected']
                ? const Color.fromARGB(255, 193, 74, 125)
                : const Color(0xFFe2e8f0),
            width: account['selected'] ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: account['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                account['icon'],
                color: account['color'],
                size: 28,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account['type'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2d3748),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    account['id'],
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF718096),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    account['solde'],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 193, 74, 125),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: account['selected']
                    ? const Color.fromARGB(255, 193, 74, 125)
                    : Colors.transparent,
                border: Border.all(
                  color: account['selected']
                      ? const Color.fromARGB(255, 193, 74, 125)
                      : const Color(0xFFcbd5e0),
                  width: 2,
                ),
              ),
              child: account['selected']
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  // ÉTAPE 3 - SÉLECTION DES DROITS
  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Droits et permissions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2d3748),
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          'Définissez les opérations autorisées pour le mandataire',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF718096),
          ),
        ),
        const SizedBox(height: 25),
        ..._availableRights.map((right) => _buildRightCard(right)),
        if (_getSelectedRightsCount() == 0)
          Container(
            margin: const EdgeInsets.only(top: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFfff5f5),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFfed7d7)),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Color(0xFFe53e3e), size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Sélectionnez au moins un droit',
                    style: TextStyle(
                      color: Color(0xFFe53e3e),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildRightCard(Map<String, dynamic> right) {
    return GestureDetector(
      onTap: () {
        setState(() {
          right['selected'] = !right['selected'];
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: right['selected']
              ? right['color'].withOpacity(0.05)
              : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: right['selected']
                ? right['color']
                : const Color(0xFFe2e8f0),
            width: right['selected'] ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: right['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                right['icon'],
                color: right['color'],
                size: 24,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    right['title'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2d3748),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    right['description'],
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF718096),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: right['selected']
                    ? right['color']
                    : Colors.transparent,
                border: Border.all(
                  color: right['selected']
                      ? right['color']
                      : const Color(0xFFcbd5e0),
                  width: 2,
                ),
              ),
              child: right['selected']
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            if (_currentStep > 0)
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _currentStep--;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    side: const BorderSide(
                      color: Color.fromARGB(255, 193, 74, 125),
                      width: 2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Précédent',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color.fromARGB(255, 193, 74, 125),
                    ),
                  ),
                ),
              ),
            if (_currentStep > 0) const SizedBox(width: 12),
            Expanded(
              flex: _currentStep == 0 ? 1 : 1,
              child: ElevatedButton(
                onPressed: _handleNextOrSubmit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 193, 74, 125),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  _currentStep == 2 ? 'Créer le mandataire' : 'Suivant',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFF2d3748),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFFa0aec0)),
        prefixIcon: Icon(icon, color: const Color.fromARGB(255, 193, 74, 125)),
        filled: true,
        fillColor: const Color(0xFFf7fafc),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFe2e8f0), width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFe2e8f0), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color.fromARGB(255, 193, 74, 125), width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFe53e3e), width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFe53e3e), width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 12,
        ),
      ),
    );
  }

  void _handleNextOrSubmit() {
    FocusScope.of(context).unfocus();

    if (_currentStep == 0) {
      if (_formKey.currentState!.validate()) {
        setState(() {
          _currentStep++;
        });
      }
    } else if (_currentStep == 1) {
      if (_getSelectedAccountsCount() == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Veuillez sélectionner au moins un compte'),
            backgroundColor: Colors.red[600],
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        return;
      }
      setState(() {
        _currentStep++;
      });
    } else if (_currentStep == 2) {
      if (_getSelectedRightsCount() == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Veuillez sélectionner au moins un droit'),
            backgroundColor: Colors.red[600],
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        return;
      }
      _createMandataire();
    }
  }

  int _getSelectedAccountsCount() {
    return _availableAccounts.where((acc) => acc['selected'] == true).length;
  }

  int _getSelectedRightsCount() {
    return _availableRights.where((right) => right['selected'] == true).length;
  }

  void _createMandataire() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final selectedAccounts = _availableAccounts
            .where((acc) => acc['selected'] == true)
            .toList();
        final selectedRights = _availableRights
            .where((right) => right['selected'] == true)
            .toList();

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Color(0xFF38a169), size: 28),
              SizedBox(width: 10),
              Text(
                'Confirmation',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2d3748),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Récapitulatif du mandataire :',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2d3748),
                  ),
                ),
                const SizedBox(height: 15),
                _buildSummaryItem(
                  'Nom complet',
                  '${_nomController.text} ${_prenomController.text}',
                ),
                _buildSummaryItem('Email', _emailController.text),
                _buildSummaryItem('Téléphone', _telephoneController.text),
                const Divider(height: 25),
                Text(
                  'Comptes (${selectedAccounts.length})',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2d3748),
                  ),
                ),
                const SizedBox(height: 8),
                ...selectedAccounts.map(
                  (acc) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        Icon(acc['icon'], size: 16, color: acc['color']),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            acc['type'],
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(height: 25),
                Text(
                  'Droits (${selectedRights.length})',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2d3748),
                  ),
                ),
                const SizedBox(height: 8),
                ...selectedRights.map(
                  (right) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        Icon(right['icon'], size: 16, color: right['color']),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            right['title'],
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Annuler',
                style: TextStyle(color: Color(0xFF718096)),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Mandataire créé avec succès !'),
                    backgroundColor: Colors.green[600],
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 193, 74, 125),
              ),
              child: const Text('Confirmer'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF718096),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF2d3748),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}