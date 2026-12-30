import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'rental_conditions_screen.dart';

class PropertyDetailsScreen extends StatefulWidget {
  const PropertyDetailsScreen({Key? key}) : super(key: key);

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  int selectedType = 0; // 0: Appartement, 1: Maison, 2: Bureau, 3: Fond de commerce
  int selectedFloor = 5; // Example default
  int selectedRooms = 3; // Example default
  int selectedFurnished = 0; // 0: Meublé, 1: Vide
  TextEditingController surfaceController = TextEditingController(text: '80');

  final List<String> propertyTypes = [
    'Appartement', 'Maison', 'Bureau', 'Fond de commerce'
  ];

  final List<String> floorLabels = [
    'RC', '1', '2', '3', '4', '5', '6', '7', '8', '9', '10', '11+'
  ];

  final List<String> roomLabels = [
    '1', '2', '3', '4', '5', '6+'
  ];

  @override
  void dispose() {
    surfaceController.dispose();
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
          'À propos du bien',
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
                  const Text('Type de bien', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(propertyTypes.length, (i) => ChoiceChip(
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.radio_button_unchecked,
                            size: 16,
                            color: selectedType == i ? Colors.red : Colors.grey,
                          ),
                          const SizedBox(width: 4),
                          Text(propertyTypes[i]),
                        ],
                      ),
                      selected: selectedType == i,
                      onSelected: (_) => setState(() => selectedType = i),
                      selectedColor: Colors.red[50],
                      labelStyle: TextStyle(color: selectedType == i ? Colors.red : Colors.grey),
                      side: BorderSide(color: selectedType == i ? Colors.red : Colors.grey[300]!, width: 2.0),
                      backgroundColor: Colors.white,
                    )),
                  ),
                  const SizedBox(height: 18),
                  const Text('Étage', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(floorLabels.length, (i) => ChoiceChip(
                      label: Text(floorLabels[i]),
                      selected: selectedFloor == i,
                      onSelected: (_) => setState(() => selectedFloor = i),
                      selectedColor: Colors.red[50],
                      labelStyle: TextStyle(color: selectedFloor == i ? Colors.red : Colors.grey),
                      side: BorderSide(color: selectedFloor == i ? Colors.red : Colors.grey[300]!, width: 2.0),
                      backgroundColor: Colors.white,
                    )),
                  ),
                  const SizedBox(height: 18),
                  const Text('Nombre de chambres', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(roomLabels.length, (i) => ChoiceChip(
                      label: Text(roomLabels[i]),
                      selected: selectedRooms == i,
                      onSelected: (_) => setState(() => selectedRooms = i),
                      selectedColor: Colors.red[50],
                      labelStyle: TextStyle(color: selectedRooms == i ? Colors.red : Colors.grey),
                      side: BorderSide(color: selectedRooms == i ? Colors.red : Colors.grey[300]!, width: 2.0),
                      backgroundColor: Colors.white,
                    )),
                  ),
                  const SizedBox(height: 18),
                  const Text('Meublé ou vide ?', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: ChoiceChip(
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.radio_button_unchecked,
                                size: 16,
                                color: selectedFurnished == 0 ? Colors.red : Colors.grey,
                              ),
                              const SizedBox(width: 4),
                              const Text('Meublé'),
                            ],
                          ),
                          selected: selectedFurnished == 0,
                          onSelected: (_) => setState(() => selectedFurnished = 0),
                          selectedColor: Colors.red[50],
                          labelStyle: TextStyle(color: selectedFurnished == 0 ? Colors.red : Colors.grey),
                          side: BorderSide(color: selectedFurnished == 0 ? Colors.red : Colors.grey[300]!, width: 2.0),
                          backgroundColor: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ChoiceChip(
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.radio_button_unchecked,
                                size: 16,
                                color: selectedFurnished == 1 ? Colors.red : Colors.grey,
                              ),
                              const SizedBox(width: 4),
                              const Text('Vide'),
                            ],
                          ),
                          selected: selectedFurnished == 1,
                          onSelected: (_) => setState(() => selectedFurnished = 1),
                          selectedColor: Colors.red[50],
                          labelStyle: TextStyle(color: selectedFurnished == 1 ? Colors.red : Colors.grey),
                          side: BorderSide(color: selectedFurnished == 1 ? Colors.red : Colors.grey[300]!, width: 2.0),
                          backgroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const Text('Surface du bien', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: surfaceController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: '80 m²',
                      suffixText: 'm²',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[400]!, width: 1.5),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                    ),
                    style: const TextStyle(fontSize: 16, color: Colors.black),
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
                    MaterialPageRoute(builder: (context) => const RentalConditionsScreen()),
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