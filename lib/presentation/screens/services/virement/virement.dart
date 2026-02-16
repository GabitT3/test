import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:first_trust/presentation/widgets/loading_overlay.dart';
import 'package:first_trust/presentation/screens/signup/pin_bank.dart';

class VirementPage extends StatefulWidget {
  const VirementPage({super.key});

  @override
  State<VirementPage> createState() => _VirementPageState();
}

class _VirementPageState extends State<VirementPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(0.0, 0.0),
            end: Alignment(0.0, 0.30),
            colors: [Color(0xFF8C1D6B), Color(0xFFAA4B8D)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header avec back button
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      'Virements',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            offset: Offset(0, 2),
                            blurRadius: 4,
                            color: Colors.black26,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Tab Bar amélioré
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF8C1D6B), Color(0xFFAA4B8D)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(255, 16, 16, 16).withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: const Color(0xFF718096),
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  tabs: const [
                    Tab(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          'Vers mes comptes',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    Tab(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          'Vers un tiers',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Tab Views
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    _VirementPersonnelTab(),
                    _VirementTiersTab(),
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

// ============================================================================
// VIREMENT PERSONNEL TAB
// ============================================================================
class _VirementPersonnelTab extends StatefulWidget {
  const _VirementPersonnelTab();

  @override
  State<_VirementPersonnelTab> createState() => _VirementPersonnelTabState();
}

class _VirementPersonnelTabState extends State<_VirementPersonnelTab> {
  final _formKey = GlobalKey<FormState>();
  String? _debitAccount;
  String? _creditAccount;
  final _amountController = TextEditingController();
  final _motifController = TextEditingController();
  bool _isProcessing = false;

  final List<Map<String, String>> _userAccounts = [
    {
      'name': 'Compte Courant',
      'number': '50196370010001108',
      'balance': '404 076 379 FCFA',
    },
    {
      'name': 'Compte Épargne',
      'number': '50196370010001109',
      'balance': '125 000 000 FCFA',
    },
    {
      'name': 'Compte Business',
      'number': '50196370010001110',
      'balance': '85 500 000 FCFA',
    },
  ];

  String _generateReference() {
    final now = DateTime.now();
    final randomPart = (now.microsecondsSinceEpoch % 10000).toString().padLeft(4, '0');
    return 'FT-INT-${DateFormat('yyyyMMdd').format(now)}-$randomPart';
  }

  Future<void> _submitVirement() async {
    if (_formKey.currentState!.validate()) {
      final result = await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PinBankPage()),
      );

      if (result == true) {
        setState(() => _isProcessing = true);
        await Future.delayed(const Duration(seconds: 2));
        setState(() => _isProcessing = false);

        if (mounted) {
          final ref = _generateReference();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('✅ Virement effectué ! Réf: $ref'),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          );
          Navigator.pop(context);
        }
      }
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _motifController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: _isProcessing,
      message: 'Traitement en cours...',
      child: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            // Compte à débiter
            _buildFormSection(
              title: 'Compte à débiter',
              icon: Icons.account_balance_wallet,
              iconColor: const Color(0xFFe53e3e),
              child: DropdownButtonFormField<String>(
                value: _debitAccount,
                decoration: _buildInputDecoration('Sélectionnez un compte'),
                isExpanded: true,
                isDense: true,
                menuMaxHeight: 250,
                items: _userAccounts.map((account) {
                  return DropdownMenuItem<String>(
                    value: account['number'],
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          account['name']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${account['number']} • ${account['balance']}',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                }).toList(),
                selectedItemBuilder: (context) {
                  return _userAccounts.map((account) {
                    return Text(
                      '${account['name']} - ${account['number']}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                      overflow: TextOverflow.ellipsis,
                    );
                  }).toList();
                },
                onChanged: (value) => setState(() => _debitAccount = value),
                validator: (value) => value == null ? 'Veuillez sélectionner un compte' : null,
              ),
            ),

            const SizedBox(height: 16),

            // Compte à créditer
            _buildFormSection(
              title: 'Compte à créditer',
              icon: Icons.add_circle_outline,
              iconColor: const Color(0xFF38a169),
              child: DropdownButtonFormField<String>(
                value: _creditAccount,
                decoration: _buildInputDecoration('Sélectionnez un compte'),
                isExpanded: true,
                isDense: true,
                menuMaxHeight: 250,
                items: _userAccounts
                    .where((account) => account['number'] != _debitAccount)
                    .map((account) {
                  return DropdownMenuItem<String>(
                    value: account['number'],
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          account['name']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${account['number']} • ${account['balance']}',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                }).toList(),
                selectedItemBuilder: (context) {
                  return _userAccounts
                      .where((account) => account['number'] != _debitAccount)
                      .map((account) {
                    return Text(
                      '${account['name']} - ${account['number']}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                      overflow: TextOverflow.ellipsis,
                    );
                  }).toList();
                },
                onChanged: (value) => setState(() => _creditAccount = value),
                validator: (value) => value == null ? 'Veuillez sélectionner un compte' : null,
              ),
            ),

            const SizedBox(height: 16),

            // Montant
            _buildFormSection(
              title: 'Montant',
              icon: Icons.attach_money,
              iconColor: const Color(0xFF4299e1),
              child: TextFormField(
                controller: _amountController,
                decoration: _buildInputDecoration('Ex: 50 000').copyWith(
                  suffixText: 'FCFA',
                  suffixStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2d3748),
                  ),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un montant';
                  }
                  final amount = int.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return 'Montant invalide';
                  }
                  if (amount < 100) {
                    return 'Montant minimum: 100 FCFA';
                  }
                  if (amount > 10000000) {
                    return 'Montant maximum: 10 000 000 FCFA';
                  }
                  return null;
                },
              ),
            ),

            const SizedBox(height: 16),

            // Motif
            _buildFormSection(
              title: 'Motif du virement',
              icon: Icons.description,
              iconColor: const Color(0xFF10b981),
              child: TextFormField(
                controller: _motifController,
                decoration: _buildInputDecoration('Ex: Remboursement, Cadeau, Salaire...'),
                maxLines: 1,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un motif';
                  }
                  if (value.length < 5) {
                    return 'Motif trop court (min. 5 caractères)';
                  }
                  return null;
                },
              ),
            ),

            const SizedBox(height: 16),

            // Submit Button
            Container(
              height: 55,
              decoration: BoxDecoration(
               gradient: const LinearGradient(
                  colors: [Color.fromARGB(255, 211, 100, 3), Color.fromARGB(255, 204, 138, 88)],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 213, 187, 142).withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ElevatedButton.icon(
                onPressed: _submitVirement,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.lock, size: 20),
                label: const Text(
                  'Confirmer avec PIN',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildFormSection({
    required String title,
    required IconData icon,
    required Color iconColor,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFe2e8f0), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2d3748),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color.fromARGB(255, 186, 47, 107), width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color.fromARGB(255, 194, 93, 93)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFe53e3e), width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      filled: true,
      fillColor: const Color(0xFFf7fafc),
    );
  }
}

// ============================================================================
// VIREMENT TIERS TAB
// ============================================================================
class _VirementTiersTab extends StatefulWidget {
  const _VirementTiersTab();

  @override
  State<_VirementTiersTab> createState() => _VirementTiersTabState();
}

class _VirementTiersTabState extends State<_VirementTiersTab> {
  final _formKey = GlobalKey<FormState>();
  String? _debitAccount;
  String? _beneficiaryId;
  final _amountController = TextEditingController();
  final _motifController = TextEditingController();
  bool _isProcessing = false;

  final List<Map<String, String>> _userAccounts = [
    {
      'name': 'Compte Courant',
      'number': '50196370010001108',
      'balance': '404 076 379 FCFA',
    },
    {
      'name': 'Compte Épargne',
      'number': '50196370010001109',
      'balance': '125 000 000 FCFA',
    },
    {
      'name': 'Compte Business',
      'number': '50196370010001110',
      'balance': '85 500 000 FCFA',
    },
  ];

  final List<Map<String, String>> _beneficiaries = [
    {
      'id': '1',
      'name': 'Jean Dupont',
      'account': '50196370010002201',
      'bank': 'First Trust Bank',
    },
    {
      'id': '2',
      'name': 'Marie Martin',
      'account': '50196370010002202',
      'bank': 'First Trust Bank',
    },
    {
      'id': '3',
      'name': 'Pierre Bernard',
      'account': '10234567890123456',
      'bank': 'Afriland First Bank',
    },
    {
      'id': '4',
      'name': 'Sophie Leblanc',
      'account': '20345678901234567',
      'bank': 'Société Générale',
    },
  ];

  String _generateReference() {
    final now = DateTime.now();
    final randomPart = (now.microsecondsSinceEpoch % 10000).toString().padLeft(4, '0');
    return 'FT-EXT-${DateFormat('yyyyMMdd').format(now)}-$randomPart';
  }

  Future<void> _submitVirement() async {
    if (_formKey.currentState!.validate()) {
      final result = await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PinBankPage()),
      );

      if (result == true) {
        setState(() => _isProcessing = true);
        await Future.delayed(const Duration(seconds: 2));
        setState(() => _isProcessing = false);

        if (mounted) {
          final ref = _generateReference();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('✅ Virement initié ! Réf: $ref'),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          );
          Navigator.pop(context);
        }
      }
    }
  }

  void _showAddBeneficiaryDialog() {
    final nomController = TextEditingController();
    final banqueController = TextEditingController();
    final compteController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Nouveau bénéficiaire',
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
                    _buildQuickTextField(
                      controller: nomController,
                      label: 'Nom complet',
                      icon: Icons.person,
                      hint: 'Ex: Jean Dupont',
                    ),
                    const SizedBox(height: 16),
                    _buildQuickTextField(
                      controller: banqueController,
                      label: 'Banque',
                      icon: Icons.account_balance,
                      hint: 'Ex: First Trust Bank',
                    ),
                    const SizedBox(height: 16),
                    _buildQuickTextField(
                      controller: compteController,
                      label: 'Numéro de compte',
                      icon: Icons.credit_card,
                      hint: 'Ex: 50196370010002203',
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 24),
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
                              if (formKey.currentState!.validate()) {
                                final newId = (int.parse(_beneficiaries.last['id']!) + 1).toString();
                                setState(() {
                                  _beneficiaries.add({
                                    'id': newId,
                                    'name': nomController.text,
                                    'account': compteController.text,
                                    'bank': banqueController.text,
                                  });
                                  _beneficiaryId = newId;
                                });
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('✅ ${nomController.text} ajouté avec succès'),
                                    backgroundColor: Colors.green,
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 135, 3, 89),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text('Ajouter'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuickTextField({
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
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFFa0aec0)),
            prefixIcon: Icon(icon, color: const Color.fromARGB(255, 218, 132, 65)),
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
              borderSide: const BorderSide(color: Color.fromARGB(255, 168, 8, 61), width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Ce champ est requis';
            }
            return null;
          },
        ),
      ],
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _motifController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: _isProcessing,
      message: 'Traitement en cours...',
      child: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            // Compte à débiter
            _buildFormSection(
              title: 'Compte à débiter',
              icon: Icons.account_balance_wallet,
              iconColor: const Color(0xFFe53e3e),
              child: DropdownButtonFormField<String>(
                value: _debitAccount,
                decoration: _buildInputDecoration('Sélectionnez un compte'),
                isExpanded: true,
                isDense: true,
                menuMaxHeight: 250,
                items: _userAccounts.map((account) {
                  return DropdownMenuItem<String>(
                    value: account['number'],
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          account['name']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${account['number']} • ${account['balance']}',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                }).toList(),
                selectedItemBuilder: (context) {
                  return _userAccounts.map((account) {
                    return Text(
                      '${account['name']} - ${account['number']}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                      overflow: TextOverflow.ellipsis,
                    );
                  }).toList();
                },
                onChanged: (value) => setState(() => _debitAccount = value),
                validator: (value) => value == null ? 'Veuillez sélectionner un compte' : null,
              ),
            ),

            const SizedBox(height: 16),

            // Bénéficiaire avec bouton d'ajout
            _buildFormSection(
              title: 'Bénéficiaire',
              icon: Icons.person,
              iconColor: const Color(0xFF8b5cf6),
              child: Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _beneficiaryId,
                      decoration: _buildInputDecoration('Sélectionnez un bénéficiaire'),
                      isExpanded: true,
                      isDense: true,
                      menuMaxHeight: 250,
                      items: _beneficiaries.map((beneficiary) {
                        return DropdownMenuItem<String>(
                          value: beneficiary['id'],
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                beneficiary['name']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${beneficiary['account']} • ${beneficiary['bank']}',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey[600],
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      selectedItemBuilder: (context) {
                        return _beneficiaries.map((beneficiary) {
                          return Text(
                            '${beneficiary['name']} - ${beneficiary['account']}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                            overflow: TextOverflow.ellipsis,
                          );
                        }).toList();
                      },
                      onChanged: (value) => setState(() => _beneficiaryId = value),
                      validator: (value) => value == null ? 'Veuillez sélectionner un bénéficiaire' : null,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF8C1D6B), Color(0xFFAA4B8D)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(255, 105, 42, 98).withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: _showAddBeneficiaryDialog,
                      icon: const Icon(Icons.add, color: Colors.white),
                      tooltip: 'Ajouter un bénéficiaire',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Montant
            _buildFormSection(
              title: 'Montant',
              icon: Icons.attach_money,
              iconColor: const Color(0xFF4299e1),
              child: TextFormField(
                controller: _amountController,
                decoration: _buildInputDecoration('Ex: 50 000').copyWith(
                  suffixText: 'FCFA',
                  suffixStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2d3748),
                  ),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un montant';
                  }
                  final amount = int.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return 'Montant invalide';
                  }
                  if (amount < 100) {
                    return 'Montant minimum: 100 FCFA';
                  }
                  if (amount > 10000000) {
                    return 'Montant maximum: 10 000 000 FCFA';
                  }
                  return null;
                },
              ),
            ),

            const SizedBox(height: 16),

            // Motif
            _buildFormSection(
              title: 'Motif du virement',
              icon: Icons.description,
              iconColor: const Color(0xFF10b981),
              child: TextFormField(
                controller: _motifController,
                decoration: _buildInputDecoration('Ex: Remboursement, Cadeau, Salaire...'),
                maxLines: 1,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un motif';
                  }
                  if (value.length < 5) {
                    return 'Motif trop court (min. 5 caractères)';
                  }
                  return null;
                },
              ),
            ),

            const SizedBox(height: 16),

            // Submit Button
            Container(
              height: 55,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color.fromARGB(255, 211, 100, 3), Color.fromARGB(255, 204, 138, 88)],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 213, 187, 142).withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ElevatedButton.icon(
                onPressed: _submitVirement,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.lock, size: 20),
                label: const Text(
                  'Confirmer avec PIN',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildFormSection({
    required String title,
    required IconData icon,
    required Color iconColor,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFe2e8f0), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2d3748),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color.fromARGB(255, 214, 17, 122), width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFe53e3e)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFe53e3e), width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      filled: true,
      fillColor: const Color(0xFFf7fafc),
    );
  }
}