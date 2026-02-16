import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RelevePage extends StatefulWidget {
  const RelevePage({super.key});

  @override
  State<RelevePage> createState() => _RelevePageState();
}

class _RelevePageState extends State<RelevePage> {
  bool _isLoading = false;
  bool _hasError = false;
  List<Map<String, Object?>> _statements = [];

  // Mock statements (last 3 months)
  final List<Map<String, Object?>> _mockStatements = [
    {
      'period': 'Décembre 2025',
      'dateGenerated': '02 Jan 2026',
      'url': 'https://example.com/releve_dec2025.pdf',
      'size': '124 KB',
      'isDraft': false,
    },
    {
      'period': 'Novembre 2025',
      'dateGenerated': '01 Déc 2025',
      'url': 'https://example.com/releve_nov2025.pdf',
      'size': '118 KB',
      'isDraft': false,
    },
    {
      'period': 'Octobre 2025',
      'dateGenerated': '01 Nov 2025',
      'url': 'https://example.com/releve_oct2025.pdf',
      'size': '132 KB',
      'isDraft': false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _fetchStatements();
  }

  Future<void> _fetchStatements() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 800));

    // Add draft for current month if applicable
    final List<Map<String, Object?>> statements = List.from(_mockStatements);
    if (DateTime.now().year == 2026 && DateTime.now().month == 1) {
      statements.insert(0, {
        'period': 'Janvier 2026 (en cours)',
        'dateGenerated': DateFormat('dd MMM yyyy').format(DateTime.now()),
        'url': null,
        'size': '~',
        'isDraft': true,
      });
    }

    setState(() {
      _statements = statements;
      _isLoading = false;
      _hasError = false;
    });
  }

  // Calculate days between two dates
  int _daysBetween(DateTime from, DateTime to) {
    return to.difference(from).inDays.abs();
  }

  Future<void> _generateCustomReleve() async {
    final DateTime today = DateTime.now();
    final DateTime minDate = today.subtract(const Duration(days: 180)); // 6 months

    // Select start date
    final DateTime? startDate = await showDatePicker(
      context: context,
      initialDate: today.subtract(const Duration(days: 30)),
      firstDate: minDate,
      lastDate: today,
      helpText: 'Date de début',
      cancelText: 'Annuler',
      confirmText: 'OK',
    );
    if (startDate == null) return;

    // Select end date (must be >= start date, <= today, and within 180 days)
    final DateTime? endDate = await showDatePicker(
      context: context,
      initialDate: today,
      firstDate: startDate,
      lastDate: today,
      helpText: 'Date de fin',
      cancelText: 'Annuler',
      confirmText: 'OK',
    );
    if (endDate == null) return;

    // Validate 6-month limit
    final int daysDiff = _daysBetween(startDate, endDate);
    if (daysDiff > 180) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('La période ne doit pas dépasser 6 mois (180 jours).'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Simulate PDF generation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Génération du relevé du ${DateFormat('dd/MM/yyyy').format(startDate)} au ${DateFormat('dd/MM/yyyy').format(endDate)}...',
        ),
      ),
    );

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isLoading = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Relevé généré. Téléchargement en cours...'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Relevé'),
        backgroundColor: const Color.fromARGB(255, 120, 1, 116),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sélectionnez une période (max. 6 mois) ou générez un relevé personnalisé.',
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            const SizedBox(height: 16),

            // Custom Range Button
            ElevatedButton.icon(
              onPressed: _generateCustomReleve,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[200],
                foregroundColor: const Color.fromARGB(255, 208, 62, 84),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.date_range, size: 18),
              label: const Text('Relevé personnalisé'),
            ),
            const SizedBox(height: 24),

            // Statements List
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _hasError
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.error_outline, size: 60, color: Colors.red),
                              const SizedBox(height: 16),
                              const Text('Impossible de charger les relevés'),
                              TextButton(
                                onPressed: _fetchStatements,
                                child: const Text('Réessayer'),
                              ),
                            ],
                          ),
                        )
                      : _statements.isEmpty
                          ? const Center(
                              child: Text(
                                'Aucun relevé disponible',
                                style: TextStyle(color: Colors.grey),
                              ),
                            )
                          : ListView.builder(
                              itemCount: _statements.length,
                              itemBuilder: (context, index) {
                                final item = _statements[index];
                                final String period = item['period'] as String;
                                final String dateGenerated = item['dateGenerated'] as String;
                                final String? url = item['url'] as String?;
                                final String size = item['size'] as String;
                                final bool isDraft = item['isDraft'] as bool? ?? false;

                                return Card(
                                  margin: const EdgeInsets.symmetric(vertical: 6),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  child: ListTile(
                                    leading: isDraft
                                        ? const Icon(Icons.hourglass_empty, color: Color.fromARGB(255, 163, 13, 68))
                                        : const Icon(Icons.picture_as_pdf, color: Color.fromARGB(255, 161, 14, 120)),
                                    title: Text(period),
                                    subtitle: Text(
                                      '$dateGenerated${size != '~' ? ' • $size' : ''}',
                                      style: TextStyle(
                                        color: isDraft ? const Color.fromARGB(255, 143, 15, 96) : Colors.grey,
                                      ),
                                    ),
                                    trailing: isDraft
                                        ? const Text('En cours', style: TextStyle(color: Color.fromARGB(255, 67, 2, 78)))
                                        : IconButton(
                                            icon: const Icon(Icons.download, color: Color.fromARGB(255, 132, 26, 97)),
                                            onPressed: () {
                                              if (url != null && url.isNotEmpty) {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  const SnackBar(content: Text('Téléchargement...')),
                                                );
                                              } else {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  const SnackBar(content: Text('Relevé non encore disponible')),
                                                );
                                              }
                                            },
                                          ),
                                  ),
                                );
                              },
                            ),
            ),
          ],
        ),
      ),
    );
  }
}