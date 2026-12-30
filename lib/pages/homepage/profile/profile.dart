import 'dart:async';
import 'dart:io' show File, Platform;
import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart' as inset;
import 'package:wave/generated/l10n.dart';
import 'package:wave/pages/homepage.dart';
import 'package:wave/pages/homepage/goals/regulargoal/regulargoalPage.dart' show TaskNotificationService;
import 'package:wave/services/data_sync_service.dart';
import 'package:wave/services/device_service.dart';
import 'package:wave/storage/secure.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:wave/platform/os.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:wave/services/wave_connect_service.dart';
import 'package:wave/widgets/wave_dialog.dart';
import 'package:wave/storage/local_user_wipe.dart';
import 'package:wave/main.dart' show isLockedNotifier, pinEnabledNotifier;

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool isEditingUsername = false;
  bool isEditingEmail = false;
  bool isPickingImage = false;
  String usrnm = "";
  String ml = "";
  
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final FocusNode usernameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  File? profileImage;
  Uint8List? avatarBytes;

  @override
  void initState() {
    super.initState();
    loadData();
    usernameFocusNode.addListener(() {
      if (!usernameFocusNode.hasFocus && isEditingUsername) {
        _commitUsername(usernameController.text);
      }
    });
    emailFocusNode.addListener(() {
      if (!emailFocusNode.hasFocus && isEditingEmail) {
        _commitEmail(emailController.text);
      }
    });
  }

  @override
  void dispose() {
    if (isEditingUsername) {
      _commitUsername(usernameController.text, updateState: false);
    }
    if (isEditingEmail) {
      _commitEmail(emailController.text, updateState: false);
    }
    usernameFocusNode.dispose();
    emailFocusNode.dispose();
    usernameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  Future<void> _commitUsername(String value, {bool updateState = true}) async {
    final trimmed = value.trim();
    
    if (trimmed.isEmpty || trimmed == usrnm) {
      if (updateState && mounted) {
        setState(() {
          usernameController.text = usrnm;
          isEditingUsername = false;
        });
      } else {
        isEditingUsername = false;
      }
      return;
    }

    await SecureStorageService.saveName(trimmed);

    await DataSyncService.updateProfileData(trimmed, ml);

    if (updateState && mounted) {
      setState(() {
        usrnm = trimmed;
        isEditingUsername = false;
      });
    } else {
      usrnm = trimmed;
      isEditingUsername = false;
    }
  }

  Future<void> _commitEmail(String value, {bool updateState = true}) async {
    final trimmed = value.trim();
    if (trimmed.isEmpty || trimmed == ml) {
      if (updateState && mounted) {
        setState(() {
          emailController.text = ml;
          isEditingEmail = false;
        });
      } else {
        isEditingEmail = false;
      }
      return;
    }
    if (Supabase.instance.client.auth.currentUser == null) {
      if (mounted) {
        setState(() {
          emailController.text = ml;
          isEditingEmail = false;
        });
      }
      return;
    }

    final isTaken = await DataSyncService.isUsernameTaken(trimmed);
    if (isTaken) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              S.of(context).zan,
            ),
            backgroundColor: Colors.black,
            duration: const Duration(seconds: 3),
          ),
        );
        setState(() {
          emailController.text = ml; 
          isEditingEmail = false;
        });
      }
      return; 
    }

    await SecureStorageService.saveMail(trimmed);

    await DataSyncService.updateProfileData(usrnm, trimmed);

    if (updateState && mounted) {
      setState(() {
        ml = trimmed;
        isEditingEmail = false;
      });
    } else {
      ml = trimmed;
      isEditingEmail = false;
    }
  }

  Future<void> _uploadAvatarBytesForWeb(Uint8List fileBytes) async {
    try {
      final user = Supabase.instance.client.auth.currentUser;
      if (user == null) return;

      const dekStorageKey = 'ws_1_0_clean_dek';
      final base64Key = await const FlutterSecureStorage().read(key: dekStorageKey);
      if (base64Key == null || base64Key.isEmpty) return;

      final key = enc.Key.fromBase64(base64Key);
      final iv = enc.IV.fromSecureRandom(12);
      final encrypter = enc.Encrypter(enc.AES(key, mode: enc.AESMode.gcm));
      final encryptedBytes = encrypter.encryptBytes(fileBytes, iv: iv).bytes;

      final combinedBytes = BytesBuilder();
      combinedBytes.add(iv.bytes);
      combinedBytes.add(encryptedBytes);

      final storage = Supabase.instance.client.storage.from('avatars');
      final data = combinedBytes.toBytes();
      const opts = FileOptions(upsert: true, cacheControl: '0');
      try {
        await storage.uploadBinary(user.id, data, fileOptions: opts);
      } catch (e) {
        debugPrint('Web avatar upsert failed, retry via remove: $e');
        await storage.remove([user.id]);
        await storage.uploadBinary(user.id, data, fileOptions: opts);
      }
    } catch (e) {
      debugPrint('Web avatar upload error: $e');
    }
  }

  Future<void> pickImage() async {
    if (isPickingImage) return;
    setState(() => isPickingImage = true);

    try {
      final picked = await pickWaveImage();
      if (picked == null) {
        return;
      }

      final canCrop = !kIsWeb &&
          (Platform.isAndroid || Platform.isIOS) &&
          (picked.path != null && picked.path!.isNotEmpty);
      if (!canCrop) {
        final bytes = picked.bytes;
        File? saved;
        if (!kIsWeb && picked.path != null && picked.path!.isNotEmpty) {
          saved = await SecureStorageService.saveLocalAvatar(picked.path!);
        }
        saved ??= await SecureStorageService.saveAvatarFromBytes(bytes);
        if (saved != null) {
          unawaited(DataSyncService.uploadAvatar(saved));
        } else if (kIsWeb) {
          unawaited(_uploadAvatarBytesForWeb(bytes));
        }
        if (!mounted) return;
        if (saved != null) {
          await FileImage(saved).evict();
        }
        setState(() {
          avatarBytes = bytes;
          profileImage = saved;
        });
        return;
      }

      final croppedFile = await ImageCropper().cropImage(
        sourcePath: picked.path!,
        compressQuality: 90,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: S.of(context).rdkt,
            toolbarColor: Colors.white,
            toolbarWidgetColor: Colors.black,
            lockAspectRatio: true,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
            ],
          ),
          IOSUiSettings(
            title: S.of(context).rdkt,
            aspectRatioLockEnabled: true,
            resetAspectRatioEnabled: false,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
            ],
          ),
        ],
      );

      if (croppedFile == null) {
        return;
      }
      final savedAvatar = await SecureStorageService.saveLocalAvatar(croppedFile.path);

      if (savedAvatar != null) {
        await DataSyncService.uploadAvatar(savedAvatar);
        final bytes = await savedAvatar.readAsBytes();
        await SecureStorageService.saveAvatarBytes(bytes);

        if (!mounted) return;
        await FileImage(savedAvatar).evict();
        setState(() {
          profileImage = savedAvatar;
          avatarBytes = bytes;
        });
      }
    } catch (e) {
      debugPrint("Error selecting/cropping the image: $e");
    } finally {
      if (mounted) {
        setState(() => isPickingImage = false);
      }
    }
  }

  Future<void> loadData() async {
    final name = await SecureStorageService.getName();
    final mail = await SecureStorageService.getMail();

    final avatarFile = await SecureStorageService.getLocalAvatar();
    final bytes = await SecureStorageService.getAvatarBytes();

    setState(() {
      usrnm = name ?? '';
      ml = mail ?? '';
      usernameController.text = usrnm;
      emailController.text = ml;
      profileImage = avatarFile;
      avatarBytes = bytes;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: Column(
                children: [
                  Container(
                    key: ValueKey(avatarBytes?.length ?? profileImage?.path ?? 0),
                    width: 200,
                    height: 200,
                    decoration: inset.BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context).cardColor,
                      image: profileImage != null
                          ? DecorationImage(
                              image: FileImage(profileImage!),
                              fit: BoxFit.cover,
                            )
                          : avatarBytes != null
                              ? DecorationImage(
                                  image: MemoryImage(avatarBytes!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                      boxShadow: [
                        inset.BoxShadow(
                          color: Theme.of(context).shadowColor,
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                          inset: true,
                        ),
                      ],
                    ),
                    child: profileImage == null && avatarBytes == null
                        ? const Icon(
                            Icons.person,
                            size: 100,
                            color: Color.fromARGB(255, 110, 110, 110),
                          )
                        : null,
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: pickImage,
                    child: Container(
                      constraints: const BoxConstraints(
                        minHeight: 50,
                      ),
                      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      padding: const EdgeInsets.only(left: 15, right: 5),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(34),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(context).shadowColor,
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            isDark 
                                ? 'assets/icons/sectionicons/black/photoprofileblack.png'
                                : 'assets/icons/sectionicons/white/photoprofilewhite.png',
                            width: 30,
                            height: 30,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              S.of(context).ptpr,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                          const Icon(Icons.chevron_right, size: 22),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    constraints: const BoxConstraints(
                      minHeight: 100,
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(34),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context).shadowColor,
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 50,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: Row(
                                children: [
                                  Image.asset(
                                    isDark 
                                        ? 'assets/icons/sectionicons/black/nameblack.png'
                                        : 'assets/icons/sectionicons/white/namewhite.png',
                                    width: 30,
                                    height: 30,
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    S.of(context).yrnm,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 18),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isEditingUsername = true;
                              usernameController.text = usrnm;
                            });
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              usernameFocusNode.requestFocus();
                            });
                          },
                          child: Container(
                            constraints: const BoxConstraints(
                              minHeight: 50,
                            ),
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(34),
                              border: Border.all(
                                color: Colors.grey.withOpacity(0.4),
                                width: 1,
                              ),
                            ),
                            child: Center(
                              child: isEditingUsername
                                  ? TextField(
                                      controller: usernameController,
                                      textCapitalization: TextCapitalization.sentences,
                                      focusNode: usernameFocusNode,
                                      autofocus: true,
                                      textAlign: TextAlign.center,
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                      ),
                                      onSubmitted: (value) {
                                        _commitUsername(value);
                                      },
                                    )
                                  : Text(
                                      usrnm.isEmpty ? S.of(context).vdtyrnm : usrnm,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        color: Color.fromARGB(255, 110, 110, 110),
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (Supabase.instance.client.auth.currentUser != null)
                  Container(
                    constraints: const BoxConstraints(
                      minHeight: 100,
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(34),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context).shadowColor,
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 50,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: Row(
                                children: [
                                  Image.asset(
                                    isDark 
                                        ? 'assets/icons/sectionicons/black/usernameblack.png'
                                        : 'assets/icons/sectionicons/white/usernamewhite.png',
                                    width: 30,
                                    height: 30,
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    S.of(context).eml,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 18),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isEditingEmail = true;
                              emailController.text = ml;
                            });
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              emailFocusNode.requestFocus();
                            });
                          },
                          child: Container(
                            constraints: const BoxConstraints(
                              minHeight: 50,
                            ),
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(34),
                              border: Border.all(
                                color: Colors.grey.withOpacity(0.4),
                                width: 1,
                              ),
                            ),
                            child: Center(
                              child: isEditingEmail
                                  ? TextField(
                                      controller: emailController,
                                      focusNode: emailFocusNode,
                                      autofocus: true,
                                      textAlign: TextAlign.center,
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                      ),
                                      onSubmitted: (value) {
                                        _commitEmail(value);
                                      },
                                    )
                                  : Text(
                                      ml.isEmpty ? S.of(context).vdteml : ml,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        color: Color.fromARGB(255, 110, 110, 110),
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (Supabase.instance.client.auth.currentUser != null) ...[
                  InkWell(
                    borderRadius: BorderRadius.circular(34),
                    onTap: () => _showConfirmDialog(
                      title: S.of(context).viti,
                      content: S.of(context).potverviti,
                      onConfirm: () async {
                        try {
                          await TaskNotificationService.cancelAllReminders();
                        } catch (e) {
                          debugPrint("Error cancelling reminders: $e");
                        }
                        await WaveConnectService.instance.stop();
                        await DeviceService.forget();
                        await DataSyncService.stopRealtimeUpdates();
                        try {
                          await Supabase.instance.client.auth.signOut();
                        } catch (e) {
                          debugPrint("Error logging out of Supabase: $e");
                        }
                        await LocalUserWipe.wipe(clearDevicePrefs: false);
                        pinEnabledNotifier.value = false;
                        isLockedNotifier.value = false;

                        if (mounted) {
                          setState(() {
                            usernameController.clear();
                            emailController.clear();
                            profileImage = null;
                            avatarBytes = null;
                            usrnm = "";
                            ml = "";
                          });
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (context) => const Homepage()),
                            (route) => false,
                          );
                        }
                      },
                    ),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 50),
                      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(34),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(context).shadowColor,
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          S.of(context).viti,
                          style: const TextStyle(
                            fontSize: 18,
                            color: Color.fromARGB(255, 110, 110, 110),
                          ),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(34),
                    onTap: () => _showConfirmDialog(
                      title: S.of(context).dlt,
                      content: S.of(context).potverudal,
                      onConfirm: () async {
                        try {
                          final supabase = Supabase.instance.client;
                          final user = supabase.auth.currentUser;

                          if (user != null) {
                            final userId = user.id; 
                            try {
                              print('Deleting avatar: $userId');
                              final List<FileObject> response = await supabase.storage.from('avatars').remove([userId]); 
                              
                              if (response.isNotEmpty) {
                                print('The server confirmed the file deletion: ${response.first.name}');
                              } else {
                                print('The file was not deleted; an error occurred.');
                              }
                            } catch (storageError) {
                              debugPrint("Critical error executing request: $storageError");
                            }

                            await Future.delayed(const Duration(milliseconds: 500));

                            try {
                              await TaskNotificationService.cancelAllReminders();
                            } catch (e) {
                              debugPrint("Error cancelling reminders: $e");
                            }
                            print('Call delete_user_account');
                            await WaveConnectService.instance.stop();
                            await DataSyncService.stopRealtimeUpdates();
                            await DeviceService.clearLocal();
                            await supabase.rpc('delete_user_account');
                            await supabase.auth.signOut();
                          }
                        } catch (e) {
                          debugPrint("Error deleting account on the server: $e");
                        }

                        await LocalUserWipe.wipe(clearDevicePrefs: false);
                        pinEnabledNotifier.value = false;
                        isLockedNotifier.value = false;

                        if (mounted) {
                          setState(() { 
                            usernameController.clear();
                            emailController.clear();
                            profileImage = null;
                            avatarBytes = null;
                            usrnm = "";
                            ml = "";
                          });
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (context) => const Homepage()),
                            (route) => false,
                          );
                        }
                      },
                    ),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 50),
                      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(34),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(context).shadowColor,
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          S.of(context).dlt,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.red.withOpacity(0.8),
                          ),
                        ),
                      ),
                    ),
                  ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showConfirmDialog({
    required String title,
    required String content,
    required VoidCallback onConfirm,
  }) async {
    final ok = await showWaveConfirmDialog(
      context: context,
      title: title,
      message: content,
      cancelLabel: S.of(context).ot,
      confirmLabel: S.of(context).yes,
      destructive: true,
    );
    if (ok) onConfirm();
  }
}

// this code was written by WAVES