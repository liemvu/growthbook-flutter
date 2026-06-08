import 'dart:convert';
import 'dart:typed_data';

/// Public GrowthBook crypto test vectors (not production secrets).
abstract final class GrowthBookTestVectors {
  static String get encryptionKeyBase64 => base64Encode(
        Uint8List.fromList(_encryptionKeyBytes),
      );

  static String get encryptedFeaturesKeyBase64 => base64Encode(
        Uint8List.fromList(_encryptedFeaturesKeyBytes),
      );

  static String get ivBase64 => base64Encode(
        Uint8List.fromList(_ivBytes),
      );

  /// `iv.ciphertext` payload for setEncryptedFeatures round-trip tests.
  static String get encryptedFeaturesPayload =>
      '$ivBase64.${base64Encode(Uint8List.fromList(_encryptedFeaturesCiphertextBytes))}';

  static const _encryptionKeyBytes = <int>[
    54, 205, 56, 79, 153, 253, 251, 159, 107, 151, 108, 119, 74, 83, 71, 181,
  ];

  static const _encryptedFeaturesKeyBytes = <int>[
    222, 215, 222, 163, 37, 180, 194, 90, 56, 237, 176, 231, 109, 160, 228, 198,
  ];

  static const _ivBytes = <int>[
    188, 196, 160, 216, 24, 255, 34, 234, 206, 108, 59, 22, 86, 107, 228, 82,
  ];

  static const _encryptedFeaturesCiphertextBytes = <int>[
    47, 170, 173, 66, 66, 51, 40, 58, 4, 216, 56, 177, 232, 128, 10, 13, 197,
    94, 151, 195, 199, 82, 124, 201, 236, 152, 230, 46, 49, 89, 21, 0, 234,
    137, 212, 72, 160, 44, 74, 154, 252, 111, 82, 61, 164, 78, 225, 197, 77,
    13, 255, 52, 157, 195, 233, 120, 113, 133, 117, 239, 219, 231, 108, 94,
    156, 57, 194, 132, 31, 209, 224, 32, 170, 183, 49, 30, 182, 237, 20, 228,
    108, 215, 203, 81, 93, 22, 115, 107, 188, 234, 131, 60, 47, 115, 57, 241,
  ];
}
