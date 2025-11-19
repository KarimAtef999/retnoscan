import 'package:flutter/foundation.dart';

class DiseaseModel {
  final String id;
  final String name;
  final String description;
  final String causes;
  final String imageUrl;

  const DiseaseModel({
    required this.id,
    required this.name,
    required this.description,
    required this.causes,
    required this.imageUrl,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'description': description,
    'causes': causes,
    'imageUrl': imageUrl,
  };

  factory DiseaseModel.fromMap(Map<String, dynamic> map, String documentId) {
    return DiseaseModel(
      id: documentId,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      causes: map['causes'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
    );
  }
}

/// 🧠 Predefined Diseases (ready for Firestore or local use)
final List<DiseaseModel> defaultDiseases = [
  DiseaseModel(
    id: '1',
    name: 'Diabetic Retinopathy',
    causes:
    'Caused by long-term high blood sugar levels damaging retinal blood vessels. Common in people with uncontrolled diabetes.',
    description:
    'A complication of diabetes that damages the blood vessels in the retina, causing leakage or abnormal vessel growth.\n\n'
        'Symptoms:\n'
        '- Blurred or fluctuating vision\n'
        '- Dark spots or floaters\n'
        '- Gradual loss of central vision\n\n'
        '💡 If you experience any of these symptoms, do an OCT scan and upload the image to the app.',
    imageUrl: 'assets/images/diseases/diabetic_retinopathy.jpg',
  ),
  DiseaseModel(
    id: '2',
    name: 'Age-Related Macular Degeneration (AMD)',
    causes:
    'Caused by aging and thinning of the macula. Risk factors include smoking, high blood pressure, and family history.',
    description:
    'A disease affecting the macula, causing loss of sharp, central vision, common in older adults.\n\n'
        'Symptoms:\n'
        '- Difficulty seeing fine details\n'
        '- Dark or blurry central spot\n'
        '- Straight lines appearing wavy\n\n'
        '💡 Do an OCT scan and upload the image to check your retinal health.',
    imageUrl: 'assets/images/diseases/amd.jpg',
  ),
  DiseaseModel(
    id: '3',
    name: 'Retinal Detachment',
    causes:
    'Often caused by retinal tears due to aging, injury, or severe myopia (nearsightedness). Can also follow eye surgery or trauma.',
    description:
    'Occurs when the retina separates from underlying tissue, leading to sudden vision loss if untreated.\n\n'
        'Symptoms:\n'
        '- Sudden flashes of light or floaters\n'
        '- Shadow or curtain over vision\n'
        '- Loss of peripheral or central vision\n\n'
        '💡 Do an OCT scan immediately if symptoms appear.',
    imageUrl: 'assets/images/diseases/Retinal_Detachment.jpg',
  ),
  DiseaseModel(
    id: '4',
    name: 'Central Retinal Vein Occlusion (CRVO)',
    causes:
    'Caused by blockage of the main retinal vein due to blood clots. Risk factors include hypertension, diabetes, and glaucoma.',
    description:
    'A blockage in the main retinal vein causing swelling, bleeding, and potential vision damage.\n\n'
        'Symptoms:\n'
        '- Sudden blurred vision in one eye\n'
        '- Dark spots or lines in vision\n'
        '- Dull color perception.',
    imageUrl: 'assets/images/diseases/crvo.jpg',
  ),
  DiseaseModel(
    id: '5',
    name: 'Macular Hole',
    causes:
    'Usually caused by age-related shrinkage of the vitreous gel pulling on the macula. Sometimes follows injury or eye surgery.',
    description:
    'A small break in the macula, often due to aging or vitreous traction.\n\n'
        'Symptoms:\n'
        '- Distorted or missing central vision\n'
        '- Difficulty reading or recognizing faces\n'
        '- Straight lines appearing bent.',
    imageUrl: 'assets/images/diseases/Macular_Hole.jpg',
  ),
  DiseaseModel(
    id: '6',
    name: 'Epiretinal Membrane (Macular Pucker)',
    causes:
    'Formed when scar tissue develops on the retina surface, often after eye surgery, inflammation, or aging changes.',
    description:
    'A thin layer of scar tissue forming on the retina surface, causing vision distortion.\n\n'
        'Symptoms:\n'
        '- Wavy or blurred vision\n'
        '- Double vision in one eye\n'
        '- Difficulty reading small text.',
    imageUrl: 'assets/images/diseases/Epiretinal_Membrane.jpg',
  ),
  DiseaseModel(
    id: '7',
    name: 'Central Serous Chorioretinopathy (CSCR)',
    causes:
    'Usually caused by stress, use of corticosteroids, or high blood pressure leading to fluid leakage under the retina.',
    description:
    'A fluid buildup under the retina that causes detachment, often related to stress or steroid use.\n\n'
        'Symptoms:\n'
        '- Blurry or distorted central vision\n'
        '- Dark or gray spot in the center\n'
        '- Sudden change in visual clarity.',
    imageUrl: 'assets/images/diseases/CSCR.jpg',
  ),
  DiseaseModel(
    id: '8',
    name: 'Retinitis Pigmentosa',
    causes:
    'A hereditary genetic condition where light-sensitive cells in the retina degenerate over time.',
    description:
    'A group of inherited disorders causing gradual degeneration of the retina, leading to night blindness and tunnel vision.\n\n'
        'Symptoms:\n'
        '- Poor night vision\n'
        '- Tunnel vision (narrowing of visual field)\n'
        '- Gradual color vision loss.',
    imageUrl: 'assets/images/diseases/Retinitis_Pigmentosa.jpg',
  ),
];
