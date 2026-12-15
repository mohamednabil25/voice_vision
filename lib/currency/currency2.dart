import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/app_language.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:ultralytics_yolo/ultralytics_yolo.dart';

enum BanknoteArrangement { rightToLeft, topToBottom }

class CurrencyDetectionScreen extends StatefulWidget {
  const CurrencyDetectionScreen({super.key});

  @override
  State<CurrencyDetectionScreen> createState() =>
      _CurrencyDetectionScreenState();
}

class _CurrencyDetectionScreenState extends State<CurrencyDetectionScreen> {
  final FlutterTts flutterTts = FlutterTts();

  final Map<int, String> currencyClasses = {
    0: "10 Pounds",
    1: "5 Pounds",
    2: "50 Pounds",
    3: "10 Pounds",
    4: "100 Pounds",
    5: "20 Pounds",
    6: "200 Pounds",
    7: "200 Pounds",
    8: "50 Pounds",
    9: "20 Pounds",
    10: "5 Pounds",
    11: "100 Pounds",
  };

  List<YOLOResult> detections = [];

  // --------------------------------------------------
  // CURRENCY INFORMATION
  // --------------------------------------------------

  String getCurrencyName(YOLOResult detection) {
    return currencyClasses[detection.classIndex] ?? detection.className;
  }

  int getCurrencyValue(YOLOResult detection) {
    final currencyName = getCurrencyName(detection);

    return int.tryParse(currencyName.split(' ').first) ?? 0;
  }

  // Total value of all detected banknotes
  int get totalValue {
    return detections.fold(
      0,
      (sum, detection) => sum + getCurrencyValue(detection),
    );
  }

  // Average confidence of all detected banknotes
  double get averageConfidence {
    if (detections.isEmpty) return 0.0;

    final totalConfidence = detections.fold<double>(
      0.0,
      (sum, detection) => sum + detection.confidence,
    );

    return totalConfidence / detections.length;
  }

  // Count detected denominations
  Map<int, int> get currencyBreakdown {
    final Map<int, int> counts = {};

    for (final detection in detections) {
      final value = getCurrencyValue(detection);

      counts[value] = (counts[value] ?? 0) + 1;
    }

    return counts;
  }

  String detectedCurrenciesText(AppLocalizations l10n) {
    if (detections.isEmpty) {
      return l10n.message001;
    }

    final entries = currencyBreakdown.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return entries
        .map((entry) {
          if (entry.value > 1) {
            return l10n.message002(
              entry.key.toString(),
              entry.value.toString(),
            );
          }

          return l10n.message003(entry.key.toString());
        })
        .join(" • ");
  }

  // --------------------------------------------------
  // BANKNOTE ARRANGEMENT
  // --------------------------------------------------

  // Determine whether the banknotes are arranged
  // horizontally or vertically.
  BanknoteArrangement get banknoteArrangement {
    if (detections.length < 2) {
      return BanknoteArrangement.rightToLeft;
    }

    final centers = detections.map(
      (detection) => detection.normalizedBox.center,
    );

    final centerList = centers.toList();

    final xValues = centerList.map((center) => center.dx);
    final yValues = centerList.map((center) => center.dy);

    final minX = xValues.reduce((a, b) => a < b ? a : b);
    final maxX = xValues.reduce((a, b) => a > b ? a : b);

    final minY = yValues.reduce((a, b) => a < b ? a : b);
    final maxY = yValues.reduce((a, b) => a > b ? a : b);

    final horizontalDistance = maxX - minX;
    final verticalDistance = maxY - minY;

    if (horizontalDistance >= verticalDistance) {
      return BanknoteArrangement.rightToLeft;
    }

    return BanknoteArrangement.topToBottom;
  }

  String arrangementDescription(AppLocalizations l10n) {
    if (detections.isEmpty) {
      return l10n.message004;
    }

    if (detections.length == 1) {
      return l10n.message005;
    }

    switch (banknoteArrangement) {
      case BanknoteArrangement.rightToLeft:
        return l10n.message006;

      case BanknoteArrangement.topToBottom:
        return l10n.message007;
    }
  }

  // Sort banknotes according to their screen positions.
  List<YOLOResult> get detectionsInReadingOrder {
    final sorted = List<YOLOResult>.from(detections);

    switch (banknoteArrangement) {
      case BanknoteArrangement.rightToLeft:
        sorted.sort(
          (a, b) =>
              b.normalizedBox.center.dx.compareTo(a.normalizedBox.center.dx),
        );
        break;

      case BanknoteArrangement.topToBottom:
        sorted.sort(
          (a, b) =>
              a.normalizedBox.center.dy.compareTo(b.normalizedBox.center.dy),
        );
        break;
    }

    return sorted;
  }

  // Give each banknote a readable position label.
  String positionLabel(int index, int count, AppLocalizations l10n) {
    if (count == 1) {
      return l10n.message008;
    }

    if (banknoteArrangement == BanknoteArrangement.rightToLeft) {
      if (count == 2) {
        return index == 0 ? l10n.message009 : l10n.message010;
      }

      if (count == 3) {
        if (index == 0) return l10n.message009;
        if (index == 1) return l10n.message008;
        return l10n.message010;
      }

      if (index == 0) return l10n.message011;
      if (index == count - 1) return l10n.message012;

      if (index == 1) return l10n.message013;
      if (index == count - 2) return l10n.message014;

      return l10n.message015((index + 1).toString());
    }

    // Top-to-bottom position labels
    if (count == 2) {
      return index == 0 ? l10n.message016 : l10n.message017;
    }

    if (count == 3) {
      if (index == 0) return l10n.message016;
      if (index == 1) return l10n.message018;
      return l10n.message017;
    }

    if (index == 0) return l10n.message019;
    if (index == count - 1) return l10n.message020;

    if (index == 1) return l10n.message021;
    if (index == count - 2) return l10n.message022;

    return l10n.message023((index + 1).toString());
  }

  // Display each detected banknote with its position.
  String orderedBanknotesText(AppLocalizations l10n) {
    if (detections.isEmpty) {
      return l10n.message024;
    }

    final ordered = detectionsInReadingOrder;

    final descriptions = <String>[];

    for (int i = 0; i < ordered.length; i++) {
      final detection = ordered[i];

      final value = getCurrencyValue(detection);
      final position = positionLabel(i, ordered.length, l10n);

      descriptions.add(l10n.message025(value.toString(), position));
    }

    return descriptions.join(" • ");
  }

  // --------------------------------------------------
  // DETECTION CALLBACK
  // --------------------------------------------------

  void onDetection(List<YOLOResult> results) {
    if (!mounted) return;

    if (results.isEmpty && detections.isEmpty) {
      return;
    }

    // Sort by class and position so that the list order
    // remains stable between camera frames.
    final sortedResults = List<YOLOResult>.from(results)
      ..sort((a, b) {
        final classComparison = a.classIndex.compareTo(b.classIndex);

        if (classComparison != 0) {
          return classComparison;
        }

        final xComparison = a.normalizedBox.center.dx.compareTo(
          b.normalizedBox.center.dx,
        );

        if (xComparison != 0) {
          return xComparison;
        }

        return a.normalizedBox.center.dy.compareTo(b.normalizedBox.center.dy);
      });

    // Avoid rebuilding the screen when the detections
    // have barely changed.
    if (sortedResults.length == detections.length) {
      bool unchanged = true;

      for (int i = 0; i < sortedResults.length; i++) {
        final newDetection = sortedResults[i];
        final oldDetection = detections[i];

        final confidenceDifference =
            (newDetection.confidence - oldDetection.confidence).abs();

        final xDifference =
            (newDetection.normalizedBox.center.dx -
                    oldDetection.normalizedBox.center.dx)
                .abs();

        final yDifference =
            (newDetection.normalizedBox.center.dy -
                    oldDetection.normalizedBox.center.dy)
                .abs();

        if (newDetection.classIndex != oldDetection.classIndex ||
            confidenceDifference >= 0.03 ||
            xDifference >= 0.02 ||
            yDifference >= 0.02) {
          unchanged = false;
          break;
        }
      }

      if (unchanged) return;
    }

    setState(() {
      detections = sortedResults;
    });
  }

  // --------------------------------------------------
  // TEXT TO SPEECH
  // --------------------------------------------------

  Future<void> speakCurrencyResults(AppLocalizations l10n) async {
    if (detections.isEmpty) {
      await flutterTts.setLanguage(
        AppLanguage.locale.value.languageCode == 'ar' ? "ar-EG" : "en-US",
      );
      await flutterTts.speak(l10n.message024);
      return;
    }

    final total = totalValue;
    final arrangement = arrangementDescription(l10n);
    final ordered = detectionsInReadingOrder;

    final spokenBanknotes = <String>[];

    for (int i = 0; i < ordered.length; i++) {
      final detection = ordered[i];

      final value = getCurrencyValue(detection);
      final position = positionLabel(i, ordered.length, l10n);

      spokenBanknotes.add(l10n.message026(value.toString(), position));
    }

    final message =
        l10n.message027(total.toString()) +
        l10n.message028(arrangement) +
        "${spokenBanknotes.join('. ')}.";

    await flutterTts.stop();
    await flutterTts.setLanguage(
      AppLanguage.locale.value.languageCode == 'ar' ? "ar-EG" : "en-US",
    );
    await flutterTts.setSpeechRate(0.45);
    await flutterTts.setPitch(1.0);
    await flutterTts.speak(message);
  }

  // Stop speech when leaving the screen.
  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  // --------------------------------------------------
  // CLEAR RESULTS
  // --------------------------------------------------

  void clearResults() {
    setState(() {
      detections = [];
    });
  }

  // --------------------------------------------------
  // UI
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final detection = detections.isEmpty
        ? null
        : detections.reduce((a, b) => a.confidence >= b.confidence ? a : b);

    final confidence = averageConfidence;

    final cameraHeight = MediaQuery.of(context).size.height * 0.50;

    return Scaffold(
      backgroundColor: AppColors.background,

      // APP BAR
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textDark),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: LocalizedText(
          AppLocalizations.of(context)!.message029,
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // SCROLLABLE PAGE
      body: SafeArea(
        top: false,

        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),

          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Column(
            children: [
              const SizedBox(height: 12),

              // STATUS BAR
              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 18,
                ),

                decoration: BoxDecoration(
                  color: AppColors.lightBlue,
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Row(
                  children: [
                    const Icon(
                      Icons.circle,
                      color: AppColors.primary,
                      size: 14,
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: LocalizedText(
                        AppLocalizations.of(context)!.message030,
                        style: TextStyle(
                          color: AppColors.textDark,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: AppColors.lightBlue,
                        borderRadius: BorderRadius.circular(30),
                      ),

                      child: Row(
                        children: [
                          Icon(
                            Icons.camera_alt,
                            size: 17,
                            color: AppColors.primary,
                          ),

                          SizedBox(width: 6),

                          LocalizedText(
                            AppLocalizations.of(context)!.message031,
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // CAMERA PREVIEW
              SizedBox(
                height: cameraHeight,
                width: double.infinity,

                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(16),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.10),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),

                    child: Stack(
                      children: [
                        // YOLO CAMERA
                        Positioned.fill(
                          child: YOLOView(
                            modelPath: 'assets/models/best1copy.tflite',
                            task: YOLOTask.detect,
                            cameraResolution: '480p',
                            confidenceThreshold: 0.20,
                            iouThreshold: 0.7,
                            useGpu: true,
                            lensFacing: LensFacing.back,
                            onResult: onDetection,
                          ),
                        ),

                        // CAMERA LABEL
                        Positioned(
                          top: 12,
                          left: 0,
                          right: 0,

                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),

                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.45),
                                borderRadius: BorderRadius.circular(20),
                              ),

                              child: LocalizedText(
                                AppLocalizations.of(context)!.message032,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),

                        // SCAN ICON
                        PositionedDirectional(
                          top: 16,
                          end: 16,

                          child: Container(
                            width: 48,
                            height: 48,

                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),

                            child: const Icon(
                              Icons.document_scanner,
                              color: AppColors.textDark,
                              size: 25,
                            ),
                          ),
                        ),

                        // CAMERA BOTTOM RESULT
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,

                          child: Container(
                            padding: const EdgeInsets.all(14),

                            color: AppColors.lightBlue.withOpacity(0.95),

                            child: Row(
                              children: [
                                const Icon(
                                  Icons.account_balance,
                                  color: AppColors.primary,
                                ),

                                const SizedBox(width: 10),

                                Expanded(
                                  child: LocalizedText(
                                    detection == null
                                        ? AppLocalizations.of(
                                            context,
                                          )!.message033
                                        : AppLocalizations.of(
                                            context,
                                          )!.message034(
                                            detections.length.toString(),
                                          ),

                                    textAlign: TextAlign.center,

                                    style: const TextStyle(
                                      color: AppColors.textDark,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                const Icon(
                                  Icons.check_circle,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // DETECTION RESULT CARD
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: AppColors.lightBlue,
                  borderRadius: BorderRadius.circular(18),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    // AVERAGE CONFIDENCE
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),

                            decoration: BoxDecoration(
                              color: AppColors.lightBlue,
                              borderRadius: BorderRadius.circular(30),
                            ),

                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.verified,
                                  color: AppColors.primary,
                                  size: 17,
                                ),

                                const SizedBox(width: 7),

                                Flexible(
                                  child: LocalizedText(
                                    detection == null
                                        ? AppLocalizations.of(
                                            context,
                                          )!.message035
                                        : AppLocalizations.of(
                                            context,
                                          )!.message036(
                                            confidence.toStringAsFixed(0),
                                          ),

                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),

                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Container(
                          width: 50,
                          height: 50,

                          decoration: BoxDecoration(
                            color: AppColors.lightBlue,
                            borderRadius: BorderRadius.circular(14),
                          ),

                          child: const Icon(
                            Icons.currency_exchange,
                            color: AppColors.textDark,
                            size: 24,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    LocalizedText(
                      AppLocalizations.of(context)!.message037,
                      style: TextStyle(
                        color: AppColors.textGray,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8,
                      ),
                    ),

                    const SizedBox(height: 4),

                    LocalizedText(
                      detection == null
                          ? AppLocalizations.of(context)!.message038
                          : AppLocalizations.of(
                              context,
                            )!.message039(totalValue.toString()),

                      style: const TextStyle(
                        color: AppColors.textDark,
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                    const SizedBox(height: 4),

                    LocalizedText(
                      AppLocalizations.of(context)!.message040,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // DETECTED CURRENCIES
                    LocalizedText(
                      AppLocalizations.of(context)!.message041,
                      style: TextStyle(
                        color: AppColors.textGray,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 6),

                    LocalizedText(
                      detectedCurrenciesText(l10n),

                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // BANKNOTE ARRANGEMENT
                    LocalizedText(
                      AppLocalizations.of(context)!.message042,
                      style: TextStyle(
                        color: AppColors.textGray,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 6),

                    LocalizedText(
                      arrangementDescription(l10n),

                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    LocalizedText(
                      orderedBanknotesText(l10n),

                      style: const TextStyle(
                        color: AppColors.textDark,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 12),

                    if (detections.isNotEmpty)
                      LocalizedText(
                        AppLocalizations.of(
                          context,
                        )!.message034(detections.length.toString()),

                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // READ ALOUD BUTTON
              SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(
                  onPressed: () => speakCurrencyResults(l10n),

                  icon: const Icon(Icons.volume_up, size: 23),

                  label: Flexible(
                    child: LocalizedText(
                      AppLocalizations.of(context)!.message043,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 3,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // SCAN ANOTHER BANKNOTE BUTTON
              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: clearResults,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.textDark,
                    foregroundColor: Colors.white,
                    elevation: 3,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.refresh, size: 23),

                      SizedBox(width: 12),

                      Flexible(
                        child: LocalizedText(
                          AppLocalizations.of(context)!.message044,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // CLEAR RESULTS BUTTON
              SizedBox(
                width: double.infinity,

                child: OutlinedButton(
                  onPressed: clearResults,

                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.lightBlue,
                    foregroundColor: AppColors.primary,
                    side: BorderSide.none,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.delete_outline, size: 23),

                      SizedBox(width: 12),

                      Flexible(
                        child: LocalizedText(
                          AppLocalizations.of(context)!.message045,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // INFORMATION PANEL
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: AppColors.lightBlue,
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: AppColors.lightBlue,

                      child: Icon(
                        Icons.info_outline,
                        color: AppColors.primary,
                        size: 25,
                      ),
                    ),

                    SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          LocalizedText(
                            AppLocalizations.of(context)!.message046,
                            style: TextStyle(
                              color: AppColors.textGray,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 4),

                          LocalizedText(
                            AppLocalizations.of(context)!.message047,

                            style: TextStyle(
                              color: AppColors.textDark,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
