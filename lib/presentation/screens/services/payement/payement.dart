// lib/presentation/screens/services/payement/payement.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PaiementPage extends StatefulWidget {
  const PaiementPage({super.key});

  @override
  State<PaiementPage> createState() => _PaiementPageState();
}

class _PaiementPageState extends State<PaiementPage> {
  Future<void> _launchMaviance() async {
    const String mavianceUrl = 'https://demo.maviance.com/gateway?client=firsttrust_demo&lang=fr';

    try {
      final uri = Uri.parse(mavianceUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        throw 'Could not launch $mavianceUrl';
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Impossible d\'ouvrir Maviance')),
        );
      }
    }
  }

  void _handlePaymentService(String serviceName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Ouverture de $serviceName...'),
        backgroundColor: const Color(0xFF111CD6),
      ),
    );
    // Ici vous pouvez naviguer vers une page spécifique pour chaque service
    // ou ouvrir Maviance avec un service pré-sélectionné
    _launchMaviance();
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
              // Header with back button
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
                      'Paiements',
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

              const SizedBox(height: 10),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    // Maviance Section
                    Container(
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
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: Colors.grey[100],
                                  border: Border.all(
                                    color: const Color(0xFF111CD6).withOpacity(0.2),
                                  ),
                                ),
                                child: Image.asset(
                                  'assets/images/logoM.png',
                                  fit: BoxFit.contain,
                                ),
                              ),
                              const SizedBox(width: 16),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Payer via Maviance',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Color.fromARGB(255, 126, 5, 120),
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      'Plateforme de paiement sécurisée',
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Accédez à tous les services Maviance : factures, mobile money, recharges et bien plus encore.',
                            style: TextStyle(
                              color: Colors.grey[700],
                              fontSize: 14,
                              height: 1.4,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Paiement Marchand Section
                    const Text(
                      'Services de Paiement',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Sélectionnez un service pour effectuer votre paiement',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Payment Services Grid
                    Container(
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
                        children: [
                          // Row 1
                          Row(
                            children: [
                              _buildPaymentCard(
                                'ENEO',
                                Icons.electrical_services,
                                const Color(0xFFf59e0b),
                                () => _handlePaymentService('ENEO'),
                              ),
                              const SizedBox(width: 12),
                              _buildPaymentCard(
                                'Orange Money',
                                Icons.phone_android,
                                const Color(0xFFf97316),
                                () => _handlePaymentService('Orange Money'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // Row 2
                          Row(
                            children: [
                              _buildPaymentCard(
                                'MTN Money',
                                Icons.smartphone,
                                const Color(0xFFfbbf24),
                                () => _handlePaymentService('MTN Money'),
                              ),
                              const SizedBox(width: 12),
                              _buildPaymentCard(
                                'CAMTEL',
                                Icons.wifi,
                                const Color(0xFF3b82f6),
                                () => _handlePaymentService('CAMTEL'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // Row 3
                          Row(
                            children: [
                              _buildPaymentCard(
                                'Canal+',
                                Icons.tv,
                                const Color(0xFF10b981),
                                () => _handlePaymentService('Canal+'),
                              ),
                              const SizedBox(width: 12),
                              _buildPaymentCard(
                                'CamWater',
                                Icons.water_drop,
                                const Color(0xFF06b6d4),
                                () => _handlePaymentService('CamWater'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // Row 4
                          Row(
                            children: [
                              _buildPaymentCard(
                                'StarTimes',
                                Icons.live_tv,
                                const Color(0xFF8b5cf6),
                                () => _handlePaymentService('StarTimes'),
                              ),
                              const SizedBox(width: 12),
                              _buildPaymentCard(
                                'Autres Services',
                                Icons.more_horiz,
                                const Color(0xFF6366f1),
                                () => _handlePaymentService('Autres Services'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentCard(
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 120,
          decoration: BoxDecoration(
            color: color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: color.withOpacity(0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 32,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: color.withOpacity(0.9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}