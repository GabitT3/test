import 'package:flutter/material.dart';

class MicroCreditPage extends StatefulWidget {
  const MicroCreditPage({super.key});

  @override
  State<MicroCreditPage> createState() => _MicroCreditPageState();
}

class _MicroCreditPageState extends State<MicroCreditPage> {
  double _loanAmount = 100_000;
  int _months = 6;
  final bool _isEligible = true; // Simulate eligibility
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> _criteria = [
    {'label': 'Compte actif depuis +3 mois', 'met': true},
    {'label': 'Pas de retard de remboursement', 'met': true},
    {'label': 'Solde minimum moyen: 20 000 FCFA', 'met': false},
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  double get _interestRate => 5.0; // 5% for 3–6 months, 7% for 12+
  double get _totalInterest => _loanAmount * (_interestRate / 100);
  double get _totalRepay => _loanAmount + _totalInterest;
  double get _monthlyRepay => _totalRepay / _months;

  void _scrollToCalculator() {
    _scrollController.animateTo(
      300, // Approx position
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demande de Micro-Crédit'),
        backgroundColor: const Color(0xFF111CD6),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.blue.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(fontSize: 20, color: Colors.black87),
                      children: [
                        TextSpan(text: 'Besoin d’un financement rapide ? ', style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: 'Obtenez jusqu’à 500 000 FCFA en 24h.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      _buildBadge('⚡ Rapide', Colors.green),
                      _buildBadge('📱 100% digital', Colors.blue),
                      _buildBadge('🔒 Sans garantie', Colors.orange),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (!_isEligible)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.warning_amber, color: Colors.red, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '⚠️ Vous ne remplissez pas encore tous les critères. Améliorez votre éligibilité.',
                              style: const TextStyle(color: Colors.red, fontSize: 14),
                            ),
                          ),
                          IconButton(
                            onPressed: _scrollToCalculator,
                            icon: const Icon(Icons.arrow_downward, color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Eligibility Check
            const Text('Critères d’éligibilité', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            ..._criteria.map((c) => _buildCriterion(c['label'], c['met'])),
            const SizedBox(height: 24),

            // Calculator
            const Text('Simulateur de crédit', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),

            // Amount
            Row(
              children: [
                Expanded(
                  child: Slider(
                    value: _loanAmount,
                    min: 10_000,
                    max: 500_000,
                    divisions: 49,
                    activeColor: const Color(0xFF111CD6),
                    label: '${_loanAmount.toInt()} FCFA',
                    onChanged: (v) => setState(() => _loanAmount = v),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '${_loanAmount.toInt().toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => '${m[1]} ')} FCFA',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Duration
            const Text('Durée de remboursement', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [3, 6, 12].map((m) {
                return ChoiceChip(
                  label: Text('$m mois'),
                  selected: _months == m,
                  selectedColor: const Color(0xFF111CD6),
                  labelStyle: TextStyle(
                    color: _months == m ? Colors.white : const Color(0xFF111CD6),
                  ),
                  onSelected: (v) => setState(() => _months = m),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Summary
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  _buildSummaryRow(
                    'Taux d’intérêt ($_interestRate%)',
                    '${_totalInterest.toInt().toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => '${m[1]} ')} FCFA',
                  ),
                  const Divider(),
                  _buildSummaryRow(
                    'Remboursement mensuel',
                    '${_monthlyRepay.toInt().toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => '${m[1]} ')} FCFA',
                  ),
                  const Divider(),
                  _buildSummaryRow(
                    'Total à rembourser',
                    '${_totalRepay.toInt().toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => '${m[1]} ')} FCFA',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // CTA
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _isEligible
                    ? () {
                        // Navigate to form or submit
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('✅ Demande soumise. Attendez la validation.')),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isEligible ? const Color(0xFFFFCC00) : Colors.grey,
                  foregroundColor: const Color(0xFF111CD6),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 4,
                ),
                child: const Text('SOUMETTRE MA DEMANDE', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(String text, Color color) => Chip(
        label: Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        backgroundColor: color.withOpacity(0.1),
        labelStyle: TextStyle(color: color),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      );

  Widget _buildCriterion(String label, bool met) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Icon(
              met ? Icons.check_circle : Icons.cancel,
              color: met ? Colors.green : Colors.red,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: met ? Colors.green : Colors.red,
                  fontWeight: met ? FontWeight.normal : FontWeight.w500,
                ),
              ),
            ),
            if (!met)
              IconButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Améliorez ce critère pour débloquer le crédit.')),
                ),
                icon: const Icon(Icons.info_outline, size: 16, color: Colors.grey),
              ),
          ],
        ),
      );

  Widget _buildSummaryRow(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: Colors.black54)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      );
}