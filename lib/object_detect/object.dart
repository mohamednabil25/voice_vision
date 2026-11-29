import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:voice_vision/colors.dart';
import 'package:voice_vision/object_detect/item_card.dart';

class DetectedObject {
  final String label;
  final String distance;
  final IconData icon;
  const DetectedObject(this.label, this.distance, this.icon);
}

class ObjectDetectionScreen extends StatefulWidget {
  const ObjectDetectionScreen({super.key});

  @override
  State<ObjectDetectionScreen> createState() => _ObjectDetectionScreenState();
}

class _ObjectDetectionScreenState extends State<ObjectDetectionScreen>
    with WidgetsBindingObserver {
  static const double _cameraHeight = 200;

  CameraController? _controller;
  bool _torchOn = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (mounted) setState(() => _error = 'No camera found');
        return;
      }
      final back = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );
      final controller = CameraController(
        back,
        ResolutionPreset.high,
        enableAudio: false,
      );
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _controller = controller;
        _error = null;
      });
    } on CameraException catch (e) {
      if (mounted) setState(() => _error = e.description ?? e.code);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive) {
      final c = _controller;
      if (c == null) return;
      setState(() {
        _controller = null;
        _torchOn = false;
      });
      c.dispose();
    } else if (state == AppLifecycleState.resumed && _controller == null) {
      _initCamera();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  Future<void> toggleTorch() async {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    _torchOn = !_torchOn;
    await c.setFlashMode(_torchOn ? FlashMode.torch : FlashMode.off);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorss.primaryColor,
        title: const Text('Object Detect'),
        centerTitle: true,
      ),
      floatingActionButton: SizedBox(
        width: width * 0.18,
        height: height * 0.1,
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colorss.blue,
          shape: CircleBorder(),
          elevation: 5,
          child: Icon(Icons.mic, color: Colorss.primaryColor, size: 30),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Column(
        children: [
          _buildCameraHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colorss.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colorss.blue3,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "NEAREST OBJECTS",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Coffee mug on table",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          CircleAvatar(
                            backgroundColor: Colorss.blue3,
                            child: IconButton(
                              icon: const Icon(
                                Icons.volume_up,
                                color: Colorss.blue,
                              ),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xffF0F3FF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.record_voice_over, size: 20),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                "“Ceramic coffee mug standing upright on the natural wooden table, roughly 2 feet (0.8m) straight in front of your reach.”",
                                style: TextStyle(fontSize: 15, height: 1.4),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colorss.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.center_focus_weak,
                            color: Color(0xff5473AA),
                          ),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              "Other Items in Room",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xffE8EDFF),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              "2 Detected",
                              style: TextStyle(fontSize: 10),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      itemCard(
                        icon: Icons.chair_alt,
                        title: "Ergonomic Swivel Chair",
                        subtitle: "• Left side",
                      ),

                      const SizedBox(height: 10),

                      itemCard(
                        icon: Icons.meeting_room_outlined,
                        title: "Open Hallway Doorway",
                        subtitle: "• Path clear",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.refresh),
                        label: const Text("Read Full Scene"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xffDFE7FF),
                          foregroundColor: const Color(0xff233B68),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 17),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xffDFE7FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.flashlight_on),
                        color: const Color(0xff233B68),
                        padding: const EdgeInsets.all(12),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xffF0F3FF),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xffD9E5FF),
                        child: Icon(
                          Icons.record_voice_over,
                          color: Color(0xff34558B),
                        ),
                      ),

                      const SizedBox(width: 12),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "VOICE VISION HELPER",
                              style: TextStyle(
                                color: Color(0xff5473AA),
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Ask anytime: "What’s in front of me?"',
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraHeader() {
    final c = _controller;
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(28),
        bottom: Radius.circular(28),
      ),
      child: Container(
        height: _cameraHeight,
        width: double.infinity,
        color: Colors.black,
        child: (c != null && c.value.isInitialized)
            ? FittedBox(
                fit: BoxFit.cover,
                clipBehavior: Clip.hardEdge,
                child: SizedBox(
                  width: c.value.previewSize!.height,
                  height: c.value.previewSize!.width,
                  child: CameraPreview(c),
                ),
              )
            : Center(
                child: _error != null
                    ? Text(_error!, style: const TextStyle(color: Colors.white))
                    : const CircularProgressIndicator(),
              ),
      ),
    );
  }
}
