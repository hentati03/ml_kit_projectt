import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';

class MLKitService {
  // Text Recognition
  final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);

  // Barcode Scanner
  final barcodeScanner = BarcodeScanner();

  // Recognize text from image
  Future<String> recognizeText(String imagePath) async {
    final inputImage = InputImage.fromFilePath(imagePath);

    try {
      final RecognizedText recognizedText =
      await textRecognizer.processImage(inputImage);

      return recognizedText.text;
    } catch (e) {
      print('Error recognizing text: $e');
      return 'Error: Unable to recognize text';
    }
  }

  // Scan barcode from image
  Future<List<Barcode>> scanBarcode(String imagePath) async {
    final inputImage = InputImage.fromFilePath(imagePath);

    try {
      final List<Barcode> barcodes =
      await barcodeScanner.processImage(inputImage);

      return barcodes;
    } catch (e) {
      print('Error scanning barcode: $e');
      return [];
    }
  }

  // Get barcode type as string
  String getBarcodeType(BarcodeType type) {
    switch (type) {
      case BarcodeType.wifi:
        return 'WiFi';
      case BarcodeType.url:
        return 'URL';
      case BarcodeType.email:
        return 'Email';
      case BarcodeType.phone:
        return 'Phone';
      case BarcodeType.sms:
        return 'SMS';
      case BarcodeType.text:
        return 'Text';
      case BarcodeType.product:
        return 'Product';
      default:
        return 'Unknown';
    }
  }

  // Dispose resources
  void dispose() {
    textRecognizer.close();
    barcodeScanner.close();
  }
}