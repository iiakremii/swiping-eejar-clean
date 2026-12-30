import 'package:flutter/material.dart';
import 'optional_criteria_screen.dart';

class RentalConditionsScreen extends StatefulWidget {
  const RentalConditionsScreen({Key? key}) : super(key: key);

  @override
  State<RentalConditionsScreen> createState() => _RentalConditionsScreenState();
}

class _RentalConditionsScreenState extends State<RentalConditionsScreen> {
  TextEditingController rentController = TextEditingController(text: '1200');
  int selectedDeposit = 0;
  int selectedAgency = 0;

  final List<String> depositLabels = [
    '1 mois de loyer', '2 mois de loyer', '3 mois de loyer', '4 mois de loyer +'
  ];
  final List<String> agencyLabels = [
    'Sans frais', '1 mois de loyer', '2 mois de loyer', 'Négociable'
  ];

  @override
  void dispose() {
    rentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Conditions de location',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 18),
                  const Text('Loyer mensuel', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: rentController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'TND',
                      prefixText: 'TND ',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[300]!, width: 2.0),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[300]!, width: 2.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[400]!, width: 2.0),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                    ),
                    style: const TextStyle(fontSize: 16, color: Colors.black),
                  ),
                  const SizedBox(height: 24),
                  const Text('Cautionnement', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(depositLabels.length, (i) => ChoiceChip(
                      label: Text(depositLabels[i]),
                      selected: selectedDeposit == i,
                      onSelected: (_) => setState(() => selectedDeposit = i),
                      selectedColor: Colors.red[50],
                      labelStyle: TextStyle(color: selectedDeposit == i ? Colors.red : Colors.grey),
                      side: BorderSide(color: selectedDeposit == i ? Colors.red : Colors.grey[300]!, width: 2.0),
                      backgroundColor: Colors.white,
                    )),
                  ),
                  const SizedBox(height: 24),
                  const Text("Frais d'agence", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(agencyLabels.length, (i) => ChoiceChip(
                      label: Text(agencyLabels[i]),
                      selected: selectedAgency == i,
                      onSelected: (_) => setState(() => selectedAgency = i),
                      selectedColor: Colors.red[50],
                      labelStyle: TextStyle(color: selectedAgency == i ? Colors.red : Colors.grey),
                      side: BorderSide(color: selectedAgency == i ? Colors.red : Colors.grey[300]!, width: 2.0),
                      backgroundColor: Colors.white,
                    )),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const OptionalCriteriaScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Suivant  →', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }
} 