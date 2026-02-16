import 'package:flutter/material.dart';
import 'package:first_trust/presentation/widgets/appbar.dart';
import 'package:first_trust/presentation/widgets/drawer.dart';
import 'package:first_trust/presentation/screens/mandataires/newmandataire.dart';
import 'package:first_trust/presentation/screens/mandataires/voirmandataire.dart';

class MandatairesPage extends StatefulWidget {
  const MandatairesPage({super.key});

  @override
  State<MandatairesPage> createState() => _MandatairesPageState();
}

class _MandatairesPageState extends State<MandatairesPage> {
  // Liste des mandataires existants
  final List<Map<String, dynamic>> _mandataires = [
    {
      'id': '1',
      'nom': 'Nkotto',
      'prenom': 'Jean-Paul',
      'email': 'jean.nkotto@email.com',
      'telephone': '+237 677 89 45 12',
      'dateCreation': '15 Nov 2024',
      'statut': 'Actif',
      'nombreComptes': 2,
      'nombreDroits': 3,
      'avatar': 'JP',
      'color': const Color(0xFF4299e1),
      'comptes': ['Compte Courant', 'Compte Épargne'],
      'droits': ['Virements', 'Paiements', 'Consultation'],
    },
    {
      'id': '2',
      'nom': 'Mbarga',
      'prenom': 'Marie',
      'email': 'marie.mbarga@email.com',
      'telephone': '+237 694 23 56 78',
      'dateCreation': '20 Nov 2024',
      'statut': 'Actif',
      'nombreComptes': 1,
      'nombreDroits': 2,
      'avatar': 'MM',
      'color': const Color(0xFF38a169),
      'comptes': ['Compte Entreprise'],
      'droits': ['Relevés', 'Consultation'],
    },
    {
      'id': '3',
      'nom': 'Fouet',
      'prenom': 'Bernard',
      'email': 'bernard.fouet@email.com',
      'telephone': '+237 655 12 34 56',
      'dateCreation': '25 Nov 2024',
      'statut': 'Actif',
      'nombreComptes': 3,
      'nombreDroits': 4,
      'avatar': 'BF',
      'color': const Color(0xFFed8936),
      'comptes': ['Compte Courant', 'Compte Épargne', 'Compte Entreprise'],
      'droits': ['Virements', 'Paiements', 'Micro-crédit', 'Relevés'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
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
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 20,
                  ),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // En-tête avec titre et compteur
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Mes mandataires',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 160, 21, 58),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 114, 9, 88).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${_mandataires.length} mandataire${_mandataires.length > 1 ? 's' : ''}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color.fromARGB(255, 129, 15, 65),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Liste des mandataires
                      Expanded(
                        child: ListView.builder(
                          itemCount: _mandataires.length,
                          itemBuilder: (context, index) {
                            return _buildMandataireCard(_mandataires[index]);
                          },
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Bouton ajouter mandataire
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const NewMandatairePage(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.add),
                          label: const Text(
                            'Ajouter un mandataire',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 174, 48, 69),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                      ),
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

  Widget _buildMandataireCard(Map<String, dynamic> mandataire) {
    return GestureDetector(
      onTap: () {
        // Navigation vers la page de détails du mandataire
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => VoirMandatairePage(
              mandataire: mandataire,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: const Color(0xFFe2e8f0),
            width: 1,
          ),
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
            // Avatar avec initiales
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: mandataire['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  mandataire['avatar'],
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: mandataire['color'],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 15),

            // Informations du mandataire
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nom complet
                  Text(
                    '${mandataire['prenom']} ${mandataire['nom']}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2d3748),
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Email
                  Row(
                    children: [
                      const Icon(
                        Icons.email_outlined,
                        size: 14,
                        color: Color(0xFF718096),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          mandataire['email'],
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF718096),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // Téléphone
                  Row(
                    children: [
                      const Icon(
                        Icons.phone_outlined,
                        size: 14,
                        color: Color(0xFF718096),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        mandataire['telephone'],
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF718096),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Badges comptes et droits
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4299e1).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.account_balance_wallet,
                              size: 12,
                              color: Color(0xFF4299e1),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${mandataire['nombreComptes']} compte${mandataire['nombreComptes'] > 1 ? 's' : ''}',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF4299e1),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF38a169).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.verified_user,
                              size: 12,
                              color: Color(0xFF38a169),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${mandataire['nombreDroits']} droit${mandataire['nombreDroits'] > 1 ? 's' : ''}',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF38a169),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
}