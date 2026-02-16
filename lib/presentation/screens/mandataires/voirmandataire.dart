import 'package:flutter/material.dart';

class VoirMandatairePage extends StatefulWidget {
  final Map<String, dynamic> mandataire;

  const VoirMandatairePage({
    super.key,
    required this.mandataire,
  });

  @override
  State<VoirMandatairePage> createState() => _VoirMandatairePageState();
}

class _VoirMandatairePageState extends State<VoirMandatairePage> {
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
              // Header avec bouton retour
              _buildHeader(),

              // Contenu principal
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 20,
                  ),
                  child: Column(
                    children: [
                      // Carte de profil du mandataire
                      _buildProfileCard(),

                      const SizedBox(height: 25),

                      // Boutons Modifier et Supprimer
                      _buildActionButtons(),

                      const SizedBox(height: 25),

                      // Informations personnelles
                      _buildSection(
                        'Informations personnelles',
                        [
                          _buildInfoItem(
                            'Nom complet',
                            '${widget.mandataire['prenom']} ${widget.mandataire['nom']}',
                            Icons.person_outline,
                          ),
                          _buildInfoItem(
                            'Email',
                            widget.mandataire['email'],
                            Icons.email_outlined,
                          ),
                          _buildInfoItem(
                            'Téléphone',
                            widget.mandataire['telephone'],
                            Icons.phone_outlined,
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Comptes autorisés
                      _buildSection(
                        'Comptes autorisés',
                        _buildAccountsList(),
                      ),

                      const SizedBox(height: 20),

                      // Droits et permissions
                      _buildSection(
                        'Droits et permissions',
                        _buildRightsList(),
                      ),

                      const SizedBox(height: 20),

                      // Informations additionnelles
                      _buildSection(
                        'Informations additionnelles',
                        [
                          _buildInfoItem(
                            'Statut',
                            widget.mandataire['statut'],
                            Icons.check_circle_outline,
                            valueColor: Colors.green,
                          ),
                          _buildInfoItem(
                            'Date de création',
                            widget.mandataire['dateCreation'],
                            Icons.calendar_today_outlined,
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),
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

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 10),
          const Text(
            'Détails du mandataire',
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

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(24),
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
      child: Column(
        children: [
          // Avatar
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: widget.mandataire['color'].withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: widget.mandataire['color'],
                width: 3,
              ),
            ),
            child: Center(
              child: Text(
                widget.mandataire['avatar'],
                style: TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                  color: widget.mandataire['color'],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Nom complet
          Text(
            '${widget.mandataire['prenom']} ${widget.mandataire['nom']}',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2d3748),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),

          // Badges
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.green.withOpacity(0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      widget.mandataire['statut'],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Stats
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  '${widget.mandataire['nombreComptes']}',
                  'Compte${widget.mandataire['nombreComptes'] > 1 ? 's' : ''}',
                  Icons.account_balance_wallet,
                  const Color(0xFF4299e1),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  '${widget.mandataire['nombreDroits']}',
                  'Droit${widget.mandataire['nombreDroits'] > 1 ? 's' : ''}',
                  Icons.verified_user,
                  const Color(0xFF38a169),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String number,
    String label,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          Text(
            number,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _handleModifier,
            icon: const Icon(Icons.edit),
            label: const Text('Modifier'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 122, 8, 105),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _handleSupprimer,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Supprimer'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red[600],
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2d3748),
            ),
          ),
          const SizedBox(height: 15),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoItem(
    String label,
    String value,
    IconData icon, {
    Color valueColor = const Color.fromARGB(255, 205, 12, 154),
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: valueColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: valueColor,
              size: 20,
            ),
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
                    fontSize: 15,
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

  List<Widget> _buildAccountsList() {
    final comptes = widget.mandataire['comptes'] as List<dynamic>;
    return comptes
        .map(
          (compte) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 193, 74, 125).withOpacity(0.05),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: const Color.fromARGB(255, 193, 74, 125).withOpacity(0.2),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 193, 74, 125).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.account_balance_wallet,
                      color: Color.fromARGB(255, 216, 97, 144),
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      compte,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2d3748),
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.check_circle,
                    color: Color(0xFF38a169),
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        )
        .toList();
  }

  List<Widget> _buildRightsList() {
    final droits = widget.mandataire['droits'] as List<dynamic>;
    final colors = [
      const Color(0xFFed8936),
      const Color(0xFF38a169),
      const Color(0xFF2496ED),
      const Color(0xFF4299e1),
    ];

    return droits
        .asMap()
        .entries
        .map(
          (entry) {
            int index = entry.key;
            String droit = entry.value;
            Color color = colors[index % colors.length];

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: color.withOpacity(0.2)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.verified_user,
                        color: color,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        droit,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2d3748),
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.check_circle,
                      color: Color(0xFF38a169),
                      size: 20,
                    ),
                  ],
                ),
              ),
            );
          },
        )
        .toList();
  }

  void _handleModifier() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Fonctionnalité de modification en cours de développement'),
        backgroundColor: Colors.blue[600],
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  void _handleSupprimer() {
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
              Text(
                'Confirmation',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2d3748),
                ),
              ),
            ],
          ),
          content: Text(
            'Êtes-vous sûr de vouloir supprimer le mandataire ${widget.mandataire['prenom']} ${widget.mandataire['nom']} ? Cette action est irréversible.',
            style: const TextStyle(
              color: Color(0xFF718096),
              height: 1.5,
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
                    content: const Text('Mandataire supprimé avec succès'),
                    backgroundColor: Colors.red[600],
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[600],
              ),
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );
  }
}