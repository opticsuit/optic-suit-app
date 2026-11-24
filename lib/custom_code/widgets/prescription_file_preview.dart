// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PrescriptionFilePreview extends StatefulWidget {
  const PrescriptionFilePreview({
    super.key,
    this.width,
    this.height,
    this.file,
    this.onRemove,
  });

  final double? width;
  final double? height;
  final dynamic file;
  final dynamic onRemove;

  @override
  State<PrescriptionFilePreview> createState() =>
      _PrescriptionFilePreviewState();
}

class _PrescriptionFilePreviewState extends State<PrescriptionFilePreview> {
  FFUploadedFile? get _selectedFile =>
      widget.file is FFUploadedFile ? widget.file as FFUploadedFile : null;

  String get _fileName => _selectedFile?.name?.trim() ?? '';

  String get _extension {
    final name = _fileName.toLowerCase();
    final dot = name.lastIndexOf('.');
    return dot < 0 ? '' : name.substring(dot + 1);
  }

  bool get _isPdf => _extension == 'pdf';

  bool get _isImage => const {'jpg', 'jpeg', 'png'}.contains(_extension);

  @override
  Widget build(BuildContext context) {
    final file = _selectedFile;
    final bytes = file?.bytes;
    final hasFile = file != null;
    final width = widget.width ?? double.infinity;

    return Container(
      width: width,
      constraints: BoxConstraints(minHeight: widget.height ?? 180),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFD),
        border: Border.all(color: const Color(0xFFE3E8F0)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: hasFile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_isImage && bytes != null && bytes.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.memory(
                      bytes,
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  )
                else if (_isPdf)
                  const SizedBox(
                    height: 88,
                    child: Center(
                      child: Icon(
                        Icons.picture_as_pdf_outlined,
                        size: 48,
                        color: Color(0xFF1F3A87),
                      ),
                    ),
                  ),
                const SizedBox(height: 10),
                Text(
                  _fileName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1C2430),
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: widget.onRemove is Function
                        ? () => (widget.onRemove as Function)()
                        : null,
                    icon: const Icon(Icons.delete_outline, size: 18),
                    label: const Text('Remove'),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF1F3A87),
                    ),
                  ),
                ),
              ],
            )
          : const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.upload_file_outlined,
                  size: 34,
                  color: Color(0xFF1F3A87),
                ),
                SizedBox(height: 8),
                Text(
                  'Select an image or PDF prescription',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF697586),
                  ),
                ),
              ],
            ),
    );
  }
}
