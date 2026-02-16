import 'package:first_trust/presentation/screens/comptes/comptes_page.dart';
import 'package:first_trust/presentation/screens/mandataires/mandataire.dart';
import 'package:first_trust/presentation/screens/services/payement/payement.dart';
import 'package:first_trust/presentation/screens/services/releve/releve.dart';
import 'package:first_trust/presentation/screens/services/virement/virement.dart';
import 'package:flutter/material.dart';
import '../services/micro_credit/micro_credit.dart';
import 'package:first_trust/presentation/widgets/appbar.dart';
import 'package:first_trust/presentation/widgets/drawer.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const _HomeScreenBody(),
    const MandatairesPage(),
    const ComptePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      drawer: const CustomDrawer(),
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: const Color.fromARGB(255, 140, 4, 152),
            unselectedItemColor: const Color(0xFF718096),
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
              BottomNavigationBarItem(
                icon: Icon(Icons.people),
                label: 'Mandataires',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Compte',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeScreenBody extends StatelessWidget {
  const _HomeScreenBody();

  @override
  Widget build(BuildContext context) {
    return Container(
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
            // Header - Utilisation de Builder pour accéder au bon context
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

            // Cards Container
            Container(
              height: 200,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              child: PageView(children: [_buildCard(true), _buildCard(false)]),
            ),

            const SizedBox(height: 20),

            // Hub des Services
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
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
                  const Text(
                    'Hub des services',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 184, 35, 97),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildActionButton(
                        context,
                        'Relevé',
                        Icons.receipt_long,
                        const Color(0xFF4299e1),
                        const RelevePage(),
                      ),
                      _buildActionButton(
                        context,
                        'Paiement',
                        Icons.payment,
                        const Color(0xFF38a169),
                        const PaiementPage(),
                      ),
                      _buildActionButton(
                        context,
                        'Virement',
                        Icons.swap_horiz,
                        const Color(0xFFed8936),
                        const VirementPage(),
                      ),
                      _buildActionButton(
                        context,
                        'Micro Credit',
                        Icons.attach_money,
                        const Color(0xFF2496ED),
                        const MicroCreditPage(),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Transactions List
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Dernières transactions',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 184, 35, 97),
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            'Voir plus',
                            style: TextStyle(
                              color: Color(0xFFf71735),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView.builder(
                        itemCount: 5,
                        itemBuilder: (context, index) {
                          return _buildTransactionCard(index);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildCard(bool isFront) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors:
              isFront
                  ? [
                    
                    const Color.fromARGB(255, 101, 4, 72),
                    const Color.fromARGB(255, 234, 80, 188),
                    const Color.fromARGB(255, 240, 148, 213),
                  ]
                  : [
                    const Color.fromARGB(255, 226, 9, 78),
                    const Color.fromARGB(255, 166, 47, 69),
                    const Color.fromARGB(255, 244, 123, 187),
                  ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child:
            isFront
                ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Solde total',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.visibility_off,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Text(
                      '404 076 379 FCFA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'COMPTE COURANT',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 1,
                          ),
                        ),
                        Text(
                          '50196370010001108',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ],
                )
                : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Compte épargne',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.savings,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Text(
                      '125 000 000 FCFA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'COMPTE ÉPARGNE',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 1,
                          ),
                        ),
                        Text(
                          '50196370010001109',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
      ),
    );
  }

  static Widget _buildActionButton(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    Widget destination,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap:
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => destination),
            ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color.withOpacity(0.2)),
              ),
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2d3748),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildTransactionCard(int index) {
    final List<Map<String, dynamic>> transactions = [
      {
        'title': 'Supermarché Carrefour',
        'date': '12 Jan 2024',
        'amount': '-5000',
        'icon': Icons.shopping_cart,
        'color': const Color(0xFFed8936),
      },
      {
        'title': 'Virement reçu',
        'date': '11 Jan 2024',
        'amount': '+120000',
        'icon': Icons.arrow_downward,
        'color': const Color(0xFF38a169),
      },
      {
        'title': 'Paiement Netflix',
        'date': '10 Jan 2024',
        'amount': '-15900',
        'icon': Icons.play_circle_filled,
        'color': const Color(0xFFe53e3e),
      },
      {
        'title': 'Restaurant Le Bistro',
        'date': '09 Jan 2024',
        'amount': '-35500',
        'icon': Icons.restaurant,
        'color': const Color(0xFFd69e2e),
      },
      {
        'title': 'Salaire',
        'date': '08 Jan 2024',
        'amount': '+250000',
        'icon': Icons.work,
        'color': const Color(0xFF38a169),
      },
    ];

    final transaction = transactions[index % transactions.length];

    return GestureDetector(
      onTap: () {},
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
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
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: transaction['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                transaction['icon'],
                color: transaction['color'],
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transaction['title'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2d3748),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    transaction['date'],
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            Text(
              '${transaction['amount'].startsWith('+') ? '+' : ''}${transaction['amount']} Fcfa',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color:
                    transaction['amount'].startsWith('+')
                        ? const Color(0xFF38a169)
                        : const Color(0xFFe53e3e),
              ),
            ),
          ],
        ),
      ),
    );
  }
}