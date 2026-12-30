import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'property_details_screen.dart';

class ListingLocationScreen extends StatefulWidget {
  const ListingLocationScreen({Key? key}) : super(key: key);

  @override
  State<ListingLocationScreen> createState() => _ListingLocationScreenState();
}

class _ListingLocationScreenState extends State<ListingLocationScreen> {
  final TextEditingController postalCodeController = TextEditingController();
  final TextEditingController govController = TextEditingController();
  final TextEditingController delController = TextEditingController();

  List<String> selectedGovs = ['Ariana', 'Tunis'];
  List<String> selectedDels = ['Soukra', 'Aouina'];

  @override
  void dispose() {
    postalCodeController.dispose();
    govController.dispose();
    delController.dispose();
    super.dispose();
  }

  void _addGov() {
    final text = govController.text.trim();
    if (text.isNotEmpty && !selectedGovs.contains(text)) {
      setState(() {
        selectedGovs.add(text);
        govController.clear();
      });
    }
  }

  void _removeGov(String gov) {
    setState(() {
      selectedGovs.remove(gov);
    });
  }

  void _addDel() {
    final text = delController.text.trim();
    if (text.isNotEmpty && !selectedDels.contains(text)) {
      setState(() {
        selectedDels.add(text);
        delController.clear();
      });
    }
  }

  void _removeDel(String del) {
    setState(() {
      selectedDels.remove(del);
    });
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
          'Localisation',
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
                  const Text(
                    'Dans quelle gouvernerat se situe votre logement?',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: AppColors.gray900),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: govController,
                    decoration: InputDecoration(
                      hintText: 'Gouvernerat',
                      prefixIcon: const Icon(Icons.search, size: 20),
                      border: InputBorder.none,
                    ),
                    onSubmitted: (_) => _addGov(),
                  ),
                  const Divider(height: 1, color: Colors.grey),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ...selectedGovs.map((gov) => Chip(
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.location_on, size: 14, color: AppColors.gray900),
                            const SizedBox(width: 2),
                            Text(
                              gov,
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        labelPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
                        deleteIcon: const Icon(Icons.close, size: 16),
                        onDeleted: () => _removeGov(gov),
                        backgroundColor: Colors.grey[100],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: const BorderSide(color: Colors.transparent),
                        ),
                      )),
                      GestureDetector(
                        onTap: _addGov,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.add, color: Colors.black54, size: 20),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Dans quelle délégation se situe votre logement?',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: AppColors.gray900),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: delController,
                    decoration: InputDecoration(
                      hintText: 'Délégation',
                      prefixIcon: const Icon(Icons.search, size: 20),
                      border: InputBorder.none,
                    ),
                    onSubmitted: (_) => _addDel(),
                  ),
                  const Divider(height: 1, color: Colors.grey),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ...selectedDels.map((del) => Chip(
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.location_on, size: 14, color: AppColors.gray900),
                            const SizedBox(width: 2),
                            Text(
                              del,
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        labelPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
                        deleteIcon: const Icon(Icons.close, size: 16),
                        onDeleted: () => _removeDel(del),
                        backgroundColor: Colors.grey[100],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: const BorderSide(color: Colors.transparent),
                        ),
                      )),
                      GestureDetector(
                        onTap: _addDel,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.add, color: Colors.black54, size: 20),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('Code postal', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: postalCodeController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'Saisir le code postal du logement',
                      border: InputBorder.none,
                    ),
                  ),
                  const Divider(height: 1, color: Colors.grey),
                  const SizedBox(height: 20),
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
                    MaterialPageRoute(builder: (context) => const PropertyDetailsScreen()),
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