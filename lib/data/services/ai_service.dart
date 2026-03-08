import 'package:tflite_flutter/tflite_flutter.dart';

class AiService {
  Interpreter? _interpreter;

  Future<void> loadModel(String modelPath) async {
    try {
      _interpreter = await Interpreter.fromAsset(modelPath);
      print('Model loaded successfully: $modelPath');
    } catch (e) {
      print('Failed to load model: $e');
    }
  }

  List<double> runInference(List<double> input) {
    if (_interpreter == null) {
      print('Model not loaded.');
      return [];
    }
    var output = List<double>.filled(1, 0.0).reshape([1, 1]); // Assuming single output
    _interpreter!.run(input, output);
    return output[0];
  }

  void close() {
    _interpreter?.close();
  }
}
