import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

// bu model file ichida turvurgani yaxshi pageda faqat ui turishi kere

class ImageData {
  final File image;
  bool isSelected;
  ImageData({
    required this.image,
    this.isSelected = false,
  });
}

class CameraScreen extends StatefulWidget {
  final List<File>? initialImages;

  const CameraScreen({
    super.key,
    this.initialImages,
  });

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  final ImagePicker _picker = ImagePicker();
  List<ImageData> images = [];
  bool _isCameraPermissionGranted = false;
  bool _showCamera = true;
  final TextEditingController _commentController = TextEditingController();
  int _currentImageIndex = 0;

  Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  Future<void> handleCameraPermission() async {
    final hasPermission = await requestCameraPermission();
    if (hasPermission) {
      setState(() {
        _isCameraPermissionGranted = true;
      });

      if (_showCamera) {
        _takePicture();
      }
    } else {
      // Show dialog explaining why we need permission
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Разрешение камеры'),
            content: const Text(
              'Для фотографирования товаров необходим доступ к камере. Пожалуйста, предоставьте разрешение в настройках.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Отмена'),
              ),
              TextButton(
                onPressed: () => openAppSettings(),
                child: const Text('Настройки'),
              ),
            ],
          ),
        );
      }
    }
  }

  void _toggleSelection(int index) {
    setState(() {
      images[index].isSelected = !images[index].isSelected;
    });
  }

  void _finishAndReturnImages() {
    List<File> selectedImages = images
        .where((imageData) => imageData.isSelected)
        .map((imageData) => imageData.image)
        .toList();

    Navigator.pop(context, selectedImages);
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialImages != null) {
      images.addAll(
        widget.initialImages!
            .map((file) => ImageData(image: file, isSelected: true)),
      );
      setState(() {
        _showCamera = false;
      });
    }
    handleCameraPermission();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _takePicture() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.rear,
        imageQuality: 80,
      );

      if (photo != null) {
        final File imageFile = File(photo.path);
        setState(() {
          images.add(ImageData(image: imageFile, isSelected: true));
          _showCamera = false;
          _currentImageIndex = images.length - 1;
        });
      } else {
        Navigator.pop(context);
      }
    } catch (e) {
      debugPrint('Error taking picture: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isCameraPermissionGranted) {
      return const Scaffold(
        body: Center(
          child: Text('Kamera ruxsati kerak'),
        ),
      );
    }

    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    itemCount: images.length,
                    controller: PageController(initialPage: _currentImageIndex),
                    onPageChanged: (index) {
                      setState(() {
                        _currentImageIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Stack(
                        children: [
                          Column(
                            children: [
                              Expanded(
                                child: Stack(
                                  children: [
                                    Image.file(
                                      images[index].image,
                                      fit: BoxFit.contain,
                                      width: double.infinity,
                                      height: double.infinity,
                                    ),
                                    (images[index].isSelected)
                                        ? Positioned(
                                            top: 10,
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .width -
                                                60,
                                            child: IconButton(
                                              onPressed: () {
                                                _toggleSelection(index);
                                              },
                                              icon: Container(
                                                width: 35,
                                                height: 35,
                                                decoration: BoxDecoration(
                                                  color:
                                                      const Color(0xff02c6aa),
                                                  borderRadius:
                                                      BorderRadius.circular(35),
                                                  border: Border.all(
                                                    width: 1,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                child: const Center(
                                                  child: Icon(
                                                    Icons.check,
                                                    size: 25,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          )
                                        : Positioned(
                                            top: 10,
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .width -
                                                60,
                                            child: IconButton(
                                              onPressed: () {
                                                _toggleSelection(index);
                                              },
                                              icon: Container(
                                                width: 35,
                                                height: 35,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(35),
                                                  border: Border.all(
                                                    width: 1,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
            if (!_showCamera)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  color: Colors.transparent,
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom + 8,
                    left: 8,
                    right: 8,
                    top: 8,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          minLines: 1,
                          maxLines: 5,
                          controller: _commentController,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Izoh qoldiring...',
                            hintStyle: const TextStyle(
                              color: Colors.white54,
                              fontSize: 14,
                            ),
                            border: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(25)),
                              borderSide: BorderSide(color: Colors.white),
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(25)),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(25)),
                              borderSide: BorderSide(color: Colors.white),
                            ),
                            fillColor: const Color.fromARGB(255, 43, 41, 41)
                                .withOpacity(0.8),
                            filled: true,
                          ),
                        ),
                      ),
                      if (!_showCamera && images.isNotEmpty)
                        IconButton(
                          icon: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              border: Border.all(
                                width: 1,
                                color: Colors.white,
                              ),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: const Icon(
                              Icons.add_a_photo_outlined,
                              color: Colors.white,
                            ),
                          ),
                          onPressed: () => _takePicture(),
                        ),
                      IconButton(
                        icon: SizedBox(
                          width: 50,
                          height: 50,
                          child: Stack(
                            alignment: Alignment.topRight,
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: const Icon(
                                  Icons.send,
                                  color: Colors.white,
                                ),
                              ),
                              Container(
                                width: 20.w,
                                height: 20.w,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Center(
                                  child: Text(
                                    images
                                        .where(
                                            (imageData) => imageData.isSelected)
                                        .map((imageData) => imageData.image)
                                        .toList()
                                        .length
                                        .toString(),
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        onPressed: _finishAndReturnImages,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
