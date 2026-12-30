import 'dart:io' show Platform;
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';

bool get waveIsDesktop {
  if (kIsWeb) return false;
  return Platform.isWindows || Platform.isLinux || Platform.isMacOS;
}

class PickedWaveImage {
  final Uint8List bytes;
  final String? path;

  const PickedWaveImage({required this.bytes, this.path});
}

Future<PickedWaveImage?> pickWaveImage() async {
  try {
    if (waveIsDesktop) {
      final file = await openFile(
        acceptedTypeGroups: const [
          XTypeGroup(
            label: 'images',
            extensions: ['jpg', 'jpeg', 'png', 'webp', 'gif', 'bmp', 'heic'],
          ),
        ],
      );
      if (file == null) return null;
      return PickedWaveImage(
        bytes: await file.readAsBytes(),
        path: file.path,
      );
    }

    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1024,
      maxHeight: 1024,
    );
    if (picked == null) return null;
    return PickedWaveImage(
      bytes: await picked.readAsBytes(),
      path: picked.path,
    );
  } catch (e) {
    debugPrint('pickWaveImage: $e');
    return null;
  }
}

Future<void> shareWaveText(String text) async {
  try {
    await Share.share(text);
  } catch (e) {
    debugPrint('Share.share failed, copy instead: $e');
    await Clipboard.setData(ClipboardData(text: text));
  }
}

// this code was written by WAVES
