import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';

class MlService {
  // ── Analyser une image avec ML Kit ────────────────────────────────────
  Future<List<Map<String, dynamic>>> analyzeImage(String imagePath) async {
    final inputImage = InputImage.fromFilePath(imagePath);

    final labeler = ImageLabeler(
      options: ImageLabelerOptions(confidenceThreshold: 0.6),
    );

    try {
      final List<ImageLabel> labels = await labeler.processImage(inputImage);
      await labeler.close();

      // Convertir en liste de maps
      return labels.map((label) => {
        'label': label.label,
        'confidence': label.confidence,
      }).toList();

    } catch (e) {
      await labeler.close();
      return [];
    }
  }
}