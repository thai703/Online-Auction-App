import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/auction_model.dart';
import '../../data/repositories/seller_auction_repository.dart';

class CreateAuctionScreen extends ConsumerStatefulWidget {
  final AuctionModel? initialAuction;

  const CreateAuctionScreen({super.key, this.initialAuction});

  @override
  ConsumerState<CreateAuctionScreen> createState() =>
      _CreateAuctionScreenState();
}

class _CreateAuctionScreenState extends ConsumerState<CreateAuctionScreen> {
  static const Set<String> _supportedImageExtensions = {
    '.jpg',
    '.jpeg',
    '.png',
    '.gif',
    '.webp',
    '.bmp',
  };

  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _accessCodeCtrl = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  DateTime? _endTime;
  String _visibility = 'PUBLIC';
  XFile? _imageFile;
  bool _isSubmitting = false;

  bool get _isEditing => widget.initialAuction != null;

  double? _parseCurrencyInput(String rawValue) {
    final normalized = rawValue.replaceAll(RegExp(r'[^0-9]'), '');
    if (normalized.isEmpty) return null;
    return double.tryParse(normalized);
  }

  String? _readFileExtension(String rawValue) {
    final normalized = rawValue.trim().toLowerCase();
    final dotIndex = normalized.lastIndexOf('.');
    if (dotIndex < 0) return null;
    return normalized.substring(dotIndex);
  }

  bool _isSupportedImageFile(XFile file) {
    final extension =
        _readFileExtension(file.name) ?? _readFileExtension(file.path);
    return extension != null &&
        _supportedImageExtensions.contains(extension.toLowerCase());
  }

  void _showUnsupportedImageMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'This image is not supported. Please choose JPG, PNG, GIF, WEBP, or BMP.',
        ),
        backgroundColor: AppColors.error,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    final auction = widget.initialAuction;
    if (auction != null) {
      _nameCtrl.text = auction.productName;
      _descCtrl.text = auction.description ?? '';
      _priceCtrl.text = auction.startingPrice.toStringAsFixed(0);
      _endTime = auction.endTime;
      _visibility = auction.visibility;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _priceCtrl.dispose();
    _accessCodeCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (picked != null) {
      if (!_isSupportedImageFile(picked)) {
        if (!mounted) return;
        setState(() => _imageFile = null);
        _showUnsupportedImageMessage();
        return;
      }
      setState(() => _imageFile = picked);
    }
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _endTime ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: _endTime != null
          ? TimeOfDay.fromDateTime(_endTime!)
          : TimeOfDay.now(),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (time == null) return;

    setState(() {
      _endTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  Future<void> _submit(String action) async {
    if (!_formKey.currentState!.validate()) return;
    if (_endTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select an end time.'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    final startingPrice = _parseCurrencyInput(_priceCtrl.text);
    if (startingPrice == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid starting price.'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    if (_imageFile != null && !_isSupportedImageFile(_imageFile!)) {
      _showUnsupportedImageMessage();
      return;
    }
    final requiresAccessCode =
        _visibility == 'PRIVATE' &&
        _accessCodeCtrl.text.trim().isEmpty &&
        (!_isEditing || widget.initialAuction?.visibility != 'PRIVATE');
    if (requiresAccessCode) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Private auctions require an access code.'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final repo = ref.read(sellerAuctionRepositoryProvider);
      final effectiveAction =
          _isEditing && action == 'draft' ? 'update' : action;

      await repo.createOrUpdateAuction(
        id: widget.initialAuction?.id,
        productName: _nameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        startingPrice: startingPrice,
        endTime: _endTime!,
        visibility: _visibility,
        accessCode: _accessCodeCtrl.text.trim(),
        action: effectiveAction,
        imageFile: _imageFile,
      );

      ref.invalidate(sellerAuctionsListProvider);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? 'Draft updated successfully.'
                : 'Auction created successfully.',
          ),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      final rawMessage = e.toString();
      final message =
          rawMessage.contains('An unexpected error occurred') &&
                  _imageFile != null
              ? 'The server could not process this image. Please try again with JPG, PNG, GIF, WEBP, or BMP.'
              : rawMessage;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = _isEditing ? 'Edit Draft' : 'Create Listing';
    final primaryActionLabel = _isEditing ? 'PUBLISH DRAFT' : 'PUBLISH NOW';
    final secondaryActionLabel = _isEditing ? 'Save Changes' : 'Save Draft';
    final existingImageUrl = widget.initialAuction?.fullImageUrl;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
      ),
      body: _isSubmitting
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            )
          : SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        height: 220,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: AppColors.outlineVariant,
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: _buildImagePreview(existingImageUrl),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildLabel('Product Details'),
                    const SizedBox(height: 12),
                    _buildTextField(
                      controller: _nameCtrl,
                      label: 'Product Name',
                      icon: Icons.label_outline_rounded,
                      validator: (v) =>
                          v!.isEmpty ? 'Name is required' : null,
                    ),
                    const SizedBox(height: 16),
                    _buildTextField(
                      controller: _descCtrl,
                      label: 'Description',
                      icon: Icons.notes_rounded,
                      maxLines: 4,
                      validator: (v) =>
                          v!.isEmpty ? 'Description is required' : null,
                    ),
                    const SizedBox(height: 24),
                    _buildLabel('Pricing & Timing'),
                    const SizedBox(height: 12),
                    _buildTextField(
                      controller: _priceCtrl,
                      label: 'Starting Price (VND)',
                      icon: Icons.attach_money_rounded,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[0-9.,\s]'),
                        ),
                      ],
                      validator: (v) => v!.isEmpty || _parseCurrencyInput(v) == null
                          ? 'Enter valid numeric price'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    InkWell(
                      onTap: _pickDateTime,
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.outlineVariant),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.event_available_rounded,
                              color: AppColors.textSecondary,
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Auction End Time',
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _endTime != null
                                        ? DateFormat('HH:mm - dd/MM/yyyy')
                                            .format(_endTime!)
                                        : 'Not set',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: _endTime != null
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right_rounded,
                              color: AppColors.outlineVariant,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildLabel('Privacy & Access'),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _visibility,
                      icon: const Icon(Icons.keyboard_arrow_down_rounded),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.surface,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              const BorderSide(color: AppColors.outlineVariant),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              const BorderSide(color: AppColors.outlineVariant),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                            width: 2,
                          ),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'PUBLIC',
                          child: Text('Public (Visible to everyone)'),
                        ),
                        DropdownMenuItem(
                          value: 'PRIVATE',
                          child: Text('Private (Requires Access Code)'),
                        ),
                      ],
                      onChanged: (v) {
                        if (v != null) {
                          setState(() => _visibility = v);
                        }
                      },
                    ),
                    if (_visibility == 'PRIVATE') ...[
                      const SizedBox(height: 16),
                      _buildTextField(
                        controller: _accessCodeCtrl,
                        label: _isEditing
                            ? 'Secret Access Code (leave blank to keep current)'
                            : 'Secret Access Code',
                        icon: Icons.key_rounded,
                      ),
                    ],
                    const SizedBox(height: 40),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => _submit('draft'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.textSecondary,
                              side: const BorderSide(
                                color: AppColors.outlineVariant,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Text(
                              secondaryActionLabel,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          flex: 2,
                          child: ElevatedButton(
                            onPressed: () => _submit('publish'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Text(
                              primaryActionLabel,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildImagePreview(String? existingImageUrl) {
    if (_imageFile != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Image.file(File(_imageFile!.path), fit: BoxFit.cover),
      );
    }

    if (existingImageUrl != null && existingImageUrl.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Image.network(
          existingImageUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _buildUploadPlaceholder(),
        ),
      );
    }

    return _buildUploadPlaceholder();
  }

  Widget _buildUploadPlaceholder() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.add_a_photo_rounded,
            size: 32,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Tap to upload product image',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Supported: JPG, PNG, GIF, WEBP, BMP',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        prefixIcon: maxLines == 1
            ? Icon(icon, color: AppColors.textSecondary)
            : null,
        alignLabelWithHint: maxLines > 1,
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.error),
        ),
      ),
    );
  }
}
