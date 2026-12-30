import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';
import '../providers/profile_provider.dart';
import 'package:percent_indicator/percent_indicator.dart';

/// ProfileScreen is the entry point for the user's profile management area.
/// It provides a ChangeNotifierProvider for profile state and shows the main profile body.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileProvider(),
      child: const _ProfileScreenBody(),
    );
  }
}

/// _ProfileScreenBody manages the UI for editing and previewing the user's profile.
class _ProfileScreenBody extends StatefulWidget {
  const _ProfileScreenBody({Key? key}) : super(key: key);

  @override
  State<_ProfileScreenBody> createState() => _ProfileScreenBodyState();
}

class _ProfileScreenBodyState extends State<_ProfileScreenBody> {
  bool isEditing = true;
  int _tabIndex = 0;

  // Add state for replying to reviews
  int? replyingToReviewIndex;
  String replyText = '';
  List<Map<String, dynamic>> reviewReplies = [];
  List<TextEditingController> replyControllers = [];

  @override
  void initState() {
    super.initState();
    // For demo, initialize empty replies for each review
    reviewReplies = List.generate(2, (_) => {});
    replyControllers = List.generate(2, (_) => TextEditingController());
  }

  void startReply(int index) {
    setState(() {
      replyingToReviewIndex = index;
      replyText = replyControllers[index].text;
    });
  }

  void cancelReply() {
    setState(() {
      replyingToReviewIndex = null;
      replyText = '';
    });
  }

  void updateReplyText(String text) {
    setState(() {
      replyText = text;
      if (replyingToReviewIndex != null) {
        replyControllers[replyingToReviewIndex!].text = text;
        replyControllers[replyingToReviewIndex!].selection = TextSelection.fromPosition(
          TextPosition(offset: text.length),
        );
      }
    });
  }

  void sendReply(int index) {
    if (replyText.trim().isEmpty) return;
    setState(() {
      reviewReplies[index] = {
        'name': 'Vous',
        'date': DateTime.now().toString().substring(0, 16),
        'text': replyText.trim(),
      };
      replyingToReviewIndex = null;
      replyText = '';
      replyControllers[index].clear();
    });
  }

  @override
  void dispose() {
    for (final c in replyControllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Image.asset(
                  'assets/icons/eejar_logo.png',
                  width: 60,
                  height: 32,
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _tabIndex = 0;
                            isEditing = true;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: _tabIndex == 0 ? Colors.black : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          alignment: Alignment.center,
                          child: Text(
                            'Modifier',
                            style: TextStyle(
                              color: _tabIndex == 0 ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _tabIndex = 1;
                            isEditing = false;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: _tabIndex == 1 ? Colors.black : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          alignment: Alignment.center,
                          child: Text(
                            'Aperçu',
                            style: TextStyle(
                              color: _tabIndex == 1 ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (_tabIndex == 0)
                _EditProfileSection(isEditing: isEditing)
              else
                _PreviewProfileSection(
                  replyingToReviewIndex: replyingToReviewIndex,
                  replyText: replyText,
                  onReplyTap: startReply,
                  onReplyTextChanged: updateReplyText,
                  onSendReply: sendReply,
                  onCancelReply: cancelReply,
                  reviewReplies: reviewReplies,
                  replyControllers: replyControllers,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// _EditProfileSection displays the editable fields for the user's profile.
class _EditProfileSection extends StatelessWidget {
  final bool isEditing;
  const _EditProfileSection({required this.isEditing});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProfilePhotoWidget(),
        PersonalInfoSection(),
        DateOfBirthPicker(),
        DocumentTypeSelector(),
        FileUploadSection(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.only(top: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: const LinearGradient(
                colors: [Colors.red, Colors.redAccent],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.red.withOpacity(0.3),
                  spreadRadius: 1,
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: provider.isValid ? () {} : null, // TODO: Implement save logic
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Enregistrer",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// ProfilePhotoWidget displays the user's profile photo with a progress indicator.
class ProfilePhotoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);
    final percent = provider.completion.clamp(0.0, 1.0);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularPercentIndicator(
            radius: 85,
            lineWidth: 8,
            percent: percent,
            animation: true,
            animateFromLastPercent: true,
            circularStrokeCap: CircularStrokeCap.round,
            backgroundColor: Colors.white,
            progressColor: Colors.red,
            startAngle: 200,
          ),
          CircleAvatar(
            radius: 75,
            backgroundColor: Colors.white,
            backgroundImage: provider.photo.isNotEmpty
                ? AssetImage(provider.photo)
                : const AssetImage('assets/images/profile1.jpg'),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Text(
                "Complété à ${(percent * 100).toInt()}%",
                style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// PersonalInfoSection displays the user's personal information fields.
class PersonalInfoSection extends StatefulWidget {
  @override
  _PersonalInfoSectionState createState() => _PersonalInfoSectionState();
}

class _PersonalInfoSectionState extends State<PersonalInfoSection> {
  late TextEditingController _nameController;
  late TextEditingController _aboutController;
  String? lastName;
  String? lastAbout;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<ProfileProvider>(context, listen: false);
    _nameController = TextEditingController(text: provider.name);
    _aboutController = TextEditingController(text: provider.about);
    lastName = provider.name;
    lastAbout = provider.about;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final provider = Provider.of<ProfileProvider>(context, listen: false);
    if (provider.name != lastName) {
      _nameController.text = provider.name;
      lastName = provider.name;
    }
    if (provider.about != lastAbout) {
      _aboutController.text = provider.about;
      lastAbout = provider.about;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
              "Informations Personnelles",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.textPrimary)
          ),
          const SizedBox(height: 20),
          // Name field
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Votre prénom",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _nameController,
                  onChanged: (val) {
                    provider.setName(val);
                    lastName = val;
                  },
                  style: const TextStyle(fontSize: 16, color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    hintText: "Prénom",
                    hintStyle: TextStyle(color: Colors.grey[500], fontSize: 16),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                    prefixIcon: Icon(Icons.person_outline, color: Colors.grey[500]),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // About field
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "À propos de Moi",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _aboutController,
                  onChanged: (val) {
                    provider.setAbout(val);
                    lastAbout = val;
                  },
                  style: const TextStyle(fontSize: 16, color: AppColors.textPrimary),
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: "Write text here ...",
                    hintStyle: TextStyle(color: Colors.grey[500], fontSize: 16),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Icon(Icons.description_outlined, color: Colors.grey[500]),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Champ texte libre, limité à 500 caractères.",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// DateOfBirthPicker allows the user to select their date of birth.
class DateOfBirthPicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Date de naissance",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.calendar_today, size: 18),
                  label: Text(
                    provider.dateOfBirth == null
                        ? 'JJ'
                        : provider.dateOfBirth!.day.toString().padLeft(2, '0'),
                    style: const TextStyle(color: Colors.black),
                  ),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: provider.dateOfBirth ?? DateTime(2000, 1, 1),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      provider.setDateOfBirth(picked);
                    }
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.grey),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  child: Text(
                    provider.dateOfBirth == null
                        ? 'MM'
                        : provider.dateOfBirth!.month.toString().padLeft(2, '0'),
                    style: const TextStyle(color: Colors.black),
                  ),
                  onPressed: null,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.grey),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  child: Text(
                    provider.dateOfBirth == null
                        ? 'AA'
                        : provider.dateOfBirth!.year.toString(),
                    style: const TextStyle(color: Colors.black),
                  ),
                  onPressed: null,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.grey),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// DocumentTypeSelector allows the user to select their document type.
class DocumentTypeSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Attachez une pièce d'identité afin d'avoir le badge vérifié en vert",
            style: TextStyle(fontSize: 13, color: Colors.black),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              ChoiceChip(
                label: const Text('CIN'),
                selected: provider.idDocType == 'CIN',
                onSelected: (selected) {
                  provider.setIdDocType('CIN');
                },
                selectedColor: Colors.red[100],
                backgroundColor: Colors.white,
                labelStyle: TextStyle(color: provider.idDocType == 'CIN' ? Colors.red : Colors.black),
                side: const BorderSide(color: Colors.red),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Carte Pro'),
                selected: provider.idDocType == 'Carte Pro',
                onSelected: (selected) {
                  provider.setIdDocType('Carte Pro');
                },
                selectedColor: Colors.red[100],
                backgroundColor: Colors.white,
                labelStyle: TextStyle(color: provider.idDocType == 'Carte Pro' ? Colors.red : Colors.black),
                side: const BorderSide(color: Colors.red),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Passport'),
                selected: provider.idDocType == 'Passport',
                onSelected: (selected) {
                  provider.setIdDocType('Passport');
                },
                selectedColor: Colors.red[100],
                backgroundColor: Colors.white,
                labelStyle: TextStyle(color: provider.idDocType == 'Passport' ? Colors.red : Colors.black),
                side: const BorderSide(color: Colors.red),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// FileUploadSection allows the user to upload a document.
class FileUploadSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(Icons.upload_file, color: Colors.grey[400], size: 36),
            const SizedBox(height: 8),
            Text(
              provider.uploadedFileName ?? 'Télécharger le fichier ici',
              style: const TextStyle(fontSize: 15, color: Colors.black),
            ),
            const SizedBox(height: 4),
            GestureDetector(
              onTap: () {
                // TODO: Implement file picker
              },
              child: const Text(
                'ou recherchez des fichiers',
                style: TextStyle(color: Colors.red, decoration: TextDecoration.underline, fontSize: 13),
              ),
            ),
            const SizedBox(height: 12),
            if (provider.uploadedFileName != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${provider.uploadedFileSizeMB.toStringAsFixed(1)} MB', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  Text('${(provider.uploadProgress * 100).toInt()}%', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            if (provider.uploadedFileName != null)
              LinearProgressIndicator(
                value: provider.uploadProgress,
                minHeight: 6,
                backgroundColor: Colors.grey[200],
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
              ),
          ],
        ),
      ),
    );
  }
}

/// _PreviewProfileSection displays the user's profile information in a read-only format.
class _PreviewProfileSection extends StatelessWidget {
  final int? replyingToReviewIndex;
  final String replyText;
  final void Function(int) onReplyTap;
  final void Function(String) onReplyTextChanged;
  final void Function(int) onSendReply;
  final VoidCallback onCancelReply;
  final List<Map<String, dynamic>> reviewReplies;
  final List<TextEditingController> replyControllers;

  const _PreviewProfileSection({
    this.replyingToReviewIndex,
    this.replyText = '',
    required this.onReplyTap,
    required this.onReplyTextChanged,
    required this.onSendReply,
    required this.onCancelReply,
    required this.reviewReplies,
    required this.replyControllers,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);
    // Mock data for demonstration
    final String badge = "Particulier";
    final int activeListings = 3;
    final double rating = 4.0;
    final int reviewCount = 23;

    // Mock reviews
    final List<Map<String, dynamic>> reviews = [
      {
        'name': 'Mona',
        'rating': 5.0,
        'date': '18 Novembre 2024',
        'text': "Bonne expérience. Le logement correspond parfaitement à la description. Une petite amélioration sur la qualité des photos serait un plus.",
      },
      {
        'name': 'Rabii',
        'rating': 3.0,
        'date': 'November 18 2023 at 15:35',
        'text': "Le logement était correct, mais la communication pourrait être améliorée.",
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Annonceur Profile Card (unchanged)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
          child: Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundImage: provider.photo.isNotEmpty
                            ? AssetImage(provider.photo)
                            : const AssetImage('assets/images/profile1.jpg'),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Profil de l’annonceur",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.pink[100],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                "Particulier",
                                style: TextStyle(color: Colors.pink, fontWeight: FontWeight.w600, fontSize: 13),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              provider.name.isNotEmpty ? provider.name : "Nom",
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      const Text(
                        "Nombre d’annonces actives ",
                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                      ),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "$activeListings annonces actuellement disponibles",
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  Divider(height: 1, color: Colors.grey[300]),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(
                        rating.toStringAsFixed(1),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
                      ),
                      const SizedBox(width: 6),
                      Row(
                        children: List.generate(5, (index) {
                          return Icon(
                            index < rating.round()
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.amber,
                            size: 22,
                          );
                        }),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "($reviewCount avis)",
                        style: const TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        // Avis des Locataires Card (list of reviews)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 0),
          child: Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Avis des Locataires",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  ...reviews.asMap().entries.map((entry) {
                    final review = entry.value;
                    final int idx = entry.key;
                    final hasReply = reviewReplies.length > idx && reviewReplies[idx].isNotEmpty;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              review['name'],
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                            ),
                            const SizedBox(width: 8),
                            Row(
                              children: List.generate(5, (index) {
                                return Icon(
                                  index < (review['rating'] as double).round()
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: Colors.amber,
                                  size: 18,
                                );
                              }),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          review['date'],
                          style: const TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          review['text'],
                          style: const TextStyle(fontSize: 15),
                        ),
                        const SizedBox(height: 12),
                        if (replyingToReviewIndex == idx)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextField(
                                autofocus: true,
                                minLines: 1,
                                maxLines: 3,
                                onChanged: onReplyTextChanged,
                                controller: replyControllers[idx],
                                decoration: InputDecoration(
                                  hintText: 'Votre réponse...',
                                  suffixIcon: IconButton(
                                    icon: const Icon(Icons.send, color: Colors.red),
                                    onPressed: () => onSendReply(idx),
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: onCancelReply,
                                child: const Text('Annuler'),
                              ),
                            ],
                          )
                        else
                          GestureDetector(
                            onTap: () => onReplyTap(idx),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.reply, size: 18, color: Colors.black87),
                                SizedBox(width: 4),
                                Text(
                                  "Répondre",
                                  style: TextStyle(
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (hasReply) ...[
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.grey[200]!),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  reviewReplies[idx]['name'],
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  reviewReplies[idx]['date'],
                                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  reviewReplies[idx]['text'],
                                  style: const TextStyle(fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                        ],
                        if (idx != reviews.length - 1) ...[
                          const SizedBox(height: 18),
                          Divider(height: 1, color: Color(0xFFE0E0E0)),
                          const SizedBox(height: 18),
                        ],
                      ],
                    );
                  }).toList(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}