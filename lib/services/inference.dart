import 'dart:typed_data';

import '../models/prediction.dart';
import 'inference_stub.dart' if (dart.library.js_interop) 'inference_web.dart' as impl;

/// Runs the fracture model.
///
/// On the web this runs TensorFlow.js in the browser; on other platforms it
/// posts the image to the FastAPI server in `server/`.
class InferenceService {
  static Future<Prediction> predict(Uint8List bytes, String mimeType) {
    return impl.predictFracture(bytes, mimeType);
  }

  static bool get runsOnDevice => impl.onDevice;
}
