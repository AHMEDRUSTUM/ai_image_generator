import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../Core/Theme/app_theme.dart';
import '../Controllers/image_generation_controller.dart';

class ImageGenerationScreen extends ConsumerStatefulWidget {
  const ImageGenerationScreen({super.key});

  @override
  ConsumerState<ImageGenerationScreen> createState() =>
      _ImageGenerationScreenState();
}

class _ImageGenerationScreenState extends ConsumerState<ImageGenerationScreen> {
  final TextEditingController _promptController = TextEditingController();
  final List<String> _promptIdeas = const [
    "Neon ışıklarla ıslak bir siberpunk şehir manzarası",
    "Pencere önünde kitap okuyan kedi, yağlı boya dokusunda",
    "Minimal ve şık bir A harfi logosu",
    "Cam efektli koyu tema mobil uygulama arayüzü",
  ];

  @override
  void initState() {
    super.initState();
    _promptController.addListener(_onPromptChanged);
  }

  void _onPromptChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _promptController.removeListener(_onPromptChanged);
    _promptController.dispose();
    super.dispose();
  }

  Future<void> _handleGenerate() async {
    final prompt = _promptController.text.trim();
    if (prompt.isEmpty) return;

    FocusScope.of(context).unfocus();
    await ref
        .read(imageGenerationControllerProvider.notifier)
        .generateImage(prompt);
  }

  void _applyIdea(String idea) {
    if (ref.read(imageGenerationControllerProvider).isLoading) return;

    _promptController.text = idea;
    _promptController.selection = TextSelection.fromPosition(
      TextPosition(offset: idea.length),
    );
    _handleGenerate();
  }

  @override
  Widget build(BuildContext context) {
    final imageState = ref.watch(imageGenerationControllerProvider);
    final isLoading = imageState.isLoading;
    final imageEntity = imageState.asData?.value;
    final errorText = imageState.whenOrNull(error: (err, _) => err.toString());

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(context),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: AppTheme.backgroundGradient,
            ),
          ),
          Positioned(
            top: -40,
            right: -60,
            child: _AccentBlob(
              diameter: 220,
              color: AppPalette.accent.withValues(alpha: 0.2),
            ),
          ),
          Positioned(
            bottom: -20,
            left: -40,
            child: _AccentBlob(
              diameter: 180,
              color: AppPalette.accentSecondary.withValues(alpha: 0.18),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context, isLoading),
                  const SizedBox(height: 18),
                  _buildPromptCard(context, isLoading),
                  const SizedBox(height: 20),
                  _buildResultCard(
                    context,
                    isLoading: isLoading,
                    imageUrl: imageEntity?.imageUrl,
                    errorText: errorText,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppBar(
      titleSpacing: 0,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppPalette.accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppPalette.border),
            ),
            child: const Icon(
              Icons.auto_awesome,
              color: AppPalette.accent,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Yapay Zekâ Görsel Üretici",
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "Fikirlerini görsellere dönüştür",
                style: textTheme.bodySmall?.copyWith(
                  color: AppPalette.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: "Alanı temizle",
          onPressed: (_promptController.text.isEmpty)
              ? null
              : () {
                  _promptController.clear();
                },
          icon: const Icon(Icons.close_rounded),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, bool isLoading) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: AppPalette.elevatedSurface,
            border: Border.all(color: AppPalette.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.shield_moon,
                size: 18,
                color: isLoading
                    ? AppPalette.accentSecondary
                    : AppPalette.accent,
              ),
              const SizedBox(width: 8),
              Text(
                isLoading ? "Açıklama işleniyor..." : "Üretim için hazır",
                style: textTheme.labelLarge?.copyWith(
                  color: AppPalette.textMuted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          "Fikirlerini canlı görsellere dönüştür",
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          "Detaylı bir açıklama yaz, ya da hazır fikirlerden birini seç ve üret'e bas.",
          style: textTheme.bodyLarge?.copyWith(color: AppPalette.textMuted),
        ),
      ],
    );
  }

  Widget _buildPromptCard(BuildContext context, bool isLoading) {
    final textTheme = Theme.of(context).textTheme;
    final promptLength = _promptController.text.trim().length;

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: AppTheme.glassGradient,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppPalette.border),
            boxShadow: [
              BoxShadow(
                color: AppPalette.accent.withValues(alpha: 0.06),
                blurRadius: 30,
                spreadRadius: -4,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildLabelChip(),
                  const Spacer(),
                  Text(
                    "$promptLength karakter",
                    style: textTheme.labelMedium?.copyWith(
                      color: AppPalette.textMuted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _promptController,
                maxLines: 3,
                minLines: 2,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  hintText: "Bir sahne hayal et ve burada tarif et...",
                ),
                onSubmitted: (_) => _handleGenerate(),
              ),
              const SizedBox(height: 14),
              _buildIdeaChips(),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: isLoading ? null : _handleGenerate,
                      icon: isLoading
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.4,
                              ),
                            )
                          : const Icon(Icons.bolt_rounded),
                      label: Text(isLoading ? "Üretiliyor" : "Görsel üret"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    tooltip: "Alanı sıfırla",
                    onPressed: (_promptController.text.isEmpty || isLoading)
                        ? null
                        : () {
                            _promptController.clear();
                          },
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                "Optimize edilmiş bir model kullanıyoruz; işlem birkaç saniye sürebilir.",
                style: textTheme.bodySmall?.copyWith(
                  color: AppPalette.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultCard(
    BuildContext context, {
    required bool isLoading,
    required String? imageUrl,
    required String? errorText,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: AppTheme.glassGradient,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppPalette.border),
          ),
          padding: const EdgeInsets.all(16),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 320),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: _buildResultState(
              isLoading: isLoading,
              imageUrl: imageUrl,
              errorText: errorText,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultState({
    required bool isLoading,
    required String? imageUrl,
    required String? errorText,
  }) {
    if (isLoading && imageUrl != null) {
      return _ImagePreview(
        key: const ValueKey("loading-with-image"),
        imageUrl: imageUrl,
        showOverlayLoader: true,
      );
    }

    if (isLoading) {
      return _ResultStatus(
        key: const ValueKey("loading"),
        title: "Görsel hazırlanıyor",
        subtitle: "Açıklama işleniyor, genelde sadece birkaç saniye sürer...",
        icon: Icons.motion_photos_on_rounded,
        accentColor: AppPalette.accent,
        showSpinner: true,
      );
    }

    if (errorText != null) {
      return _ResultStatus(
        key: const ValueKey("error"),
        title: "Bir hata oluştu",
        subtitle: errorText,
        icon: Icons.error_outline_rounded,
        accentColor: AppPalette.warning,
      );
    }

    if (imageUrl == null) {
      return const _ResultStatus(
        key: ValueKey("empty"),
        title: "Hemen başla",
        subtitle:
            "Detaylı bir açıklama yazın ya da hazır fikirlerden birini seçin.",
        icon: Icons.auto_fix_high,
        accentColor: AppPalette.accentSecondary,
      );
    }

    return _ImagePreview(key: const ValueKey("image"), imageUrl: imageUrl);
  }

  Widget _buildLabelChip() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppPalette.border),
        color: AppPalette.elevatedSurface.withValues(alpha: 0.7),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(
            Icons.edit_note_rounded,
            size: 18,
            color: AppPalette.accentSecondary,
          ),
          SizedBox(width: 8),
          Text("Yaratıcı açıklama"),
        ],
      ),
    );
  }

  Widget _buildIdeaChips() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _promptIdeas.map((idea) {
        final isSelected = _promptController.text.trim() == idea;
        return ChoiceChip(
          label: Text(idea),
          selected: isSelected,
          onSelected: (_) => _applyIdea(idea),
          selectedColor: AppPalette.accent.withValues(alpha: 0.16),
          labelStyle: TextStyle(
            color: isSelected ? AppPalette.textPrimary : AppPalette.textMuted,
            fontWeight: FontWeight.w600,
          ),
        );
      }).toList(),
    );
  }
}

class _AccentBlob extends StatelessWidget {
  const _AccentBlob({required this.diameter, required this.color});

  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 60,
            spreadRadius: 14,
          ),
        ],
      ),
    );
  }
}

class _ResultStatus extends StatelessWidget {
  const _ResultStatus({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    this.showSpinner = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final bool showSpinner;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accentColor.withValues(alpha: 0.12),
            border: Border.all(color: accentColor.withValues(alpha: 0.4)),
          ),
          child: Icon(icon, size: 28, color: accentColor),
        ),
        const SizedBox(height: 14),
        Text(
          title,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: textTheme.bodyMedium?.copyWith(color: AppPalette.textMuted),
          textAlign: TextAlign.center,
        ),
        if (showSpinner) ...[
          const SizedBox(height: 16),
          const CircularProgressIndicator(strokeWidth: 2.6),
        ],
      ],
    );
  }
}

class _ImagePreview extends StatelessWidget {
  const _ImagePreview({
    super.key,
    required this.imageUrl,
    this.showOverlayLoader = false,
  });

  final String imageUrl;
  final bool showOverlayLoader;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AspectRatio(
          aspectRatio: 4 / 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return const Center(
                  child: CircularProgressIndicator(strokeWidth: 2.4),
                );
              },
            ),
          ),
        ),
        if (showOverlayLoader)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Center(
                child: CircularProgressIndicator(strokeWidth: 2.6),
              ),
            ),
          ),
      ],
    );
  }
}
