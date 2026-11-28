// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

Future<String> uploadPrescription(
  BuildContext context,
  FFUploadedFile? prescriptionFile,
  String jwtToken,
) async {
  String result({
    int statusCode = 0,
    bool success = false,
    String fileId = '',
    String errorMessage = '',
  }) =>
      '$statusCode|$success|$fileId|${errorMessage.replaceAll('|', ' ')}';

  if (prescriptionFile == null) {
    return result(errorMessage: 'No prescription file was provided');
  }
  final selectedFile = prescriptionFile;
  final bytes = selectedFile.bytes;
  final token = jwtToken.trim();
  if (bytes == null || bytes.isEmpty || token.isEmpty) {
    return result(errorMessage: 'File data or login token is unavailable');
  }

  try {
    var uploadBytes = Uint8List.fromList(bytes);
    var uploadFilename = selectedFile.name?.trim().isNotEmpty == true
        ? selectedFile.name!.trim()
        : 'prescription';
    final lowerFilename = uploadFilename.toLowerCase();
    final isPdf = lowerFilename.endsWith('.pdf');
    final isImage = lowerFilename.endsWith('.jpg') ||
        lowerFilename.endsWith('.jpeg') ||
        lowerFilename.endsWith('.png') ||
        lowerFilename.endsWith('.heic') ||
        lowerFilename.endsWith('.heif') ||
        lowerFilename.endsWith('.webp');

    if (isImage) {
      final decoded = img.decodeImage(uploadBytes);
      if (decoded == null) {
        return result(
            statusCode: 415,
            errorMessage: 'This image format could not be compressed');
      }
      final longestSide =
          decoded.width > decoded.height ? decoded.width : decoded.height;
      final resized = longestSide > 1600
          ? img.copyResize(
              decoded,
              width: (decoded.width * 1600 / longestSide).round(),
              height: (decoded.height * 1600 / longestSide).round(),
            )
          : decoded;
      uploadBytes = Uint8List.fromList(img.encodeJpg(resized, quality: 80));
      final baseName = uploadFilename.replaceFirst(RegExp(r'\.[^.]+$'), '');
      uploadFilename = '$baseName.jpg';
    }

    if (uploadBytes.length > 5 * 1024 * 1024) {
      return result(
        statusCode: 413,
        errorMessage:
            'This file is too large. Please choose a file smaller than 5 MB.',
      );
    }

    final uri = Uri.parse('https://opticsuit.com/api/upload.php');
    final request = http.MultipartRequest('POST', uri)
      ..headers['Authorization'] = 'Bearer $token'
      ..files.add(
        http.MultipartFile.fromBytes(
          'file',
          uploadBytes,
          filename: uploadFilename,
          contentType: isImage
              ? MediaType('image', 'jpeg')
              : lowerFilename.endsWith('.jpg') ||
                      lowerFilename.endsWith('.jpeg')
                  ? MediaType('image', 'jpeg')
                  : lowerFilename.endsWith('.png')
                      ? MediaType('image', 'png')
                      : isPdf
                          ? MediaType('application', 'pdf')
                          : null,
        ),
      );

    final streamedResponse = await request.send().timeout(
          const Duration(seconds: 60),
        );
    final response = await http.Response.fromStream(streamedResponse).timeout(
      const Duration(seconds: 60),
    );
    final dynamic decoded = jsonDecode(response.body);
    final body = decoded is Map ? decoded : <String, dynamic>{};
    var safeServerMessage = (body['error'] ??
            body['message'] ??
            body['code'] ??
            '')
        .toString()
        .replaceAll('"', "'")
        .replaceAll('\n', ' ')
        .replaceAll('\r', ' ')
        .replaceAll(RegExp(r'bearer\s+\S+', caseSensitive: false), '[redacted]')
        .replaceAll(
            RegExp(r'(token|authorization|password)\s*[:=]\s*\S+',
                caseSensitive: false),
            '[redacted]')
        .replaceAll(
            RegExp(r'[\w.+-]+@[\w.-]+\.[A-Za-z]{2,}'), '[redacted email]')
        .replaceAll(RegExp(r'[/\\][^\s:]+'), '[redacted path]');
    if (safeServerMessage.length > 240) {
      safeServerMessage = '${safeServerMessage.substring(0, 240)}...';
    }
    if (safeServerMessage.isEmpty) {
      safeServerMessage =
          response.statusCode >= 200 && response.statusCode < 300
              ? 'Server response was missing required upload data'
              : 'Server returned no safe error details';
    }
    final fileId = body['file_id'];
    final succeeded = response.statusCode >= 200 &&
        response.statusCode < 300 &&
        body['success'] == true &&
        fileId is String &&
        fileId.trim().isNotEmpty;
    if (succeeded) {
      return result(
        statusCode: response.statusCode,
        success: true,
        fileId:
            '${fileId.trim()}~${(selectedFile.name ?? 'prescription').replaceAll('~', ' ')}',
      );
    }
    return result(
        statusCode: response.statusCode, errorMessage: safeServerMessage);
  } on TimeoutException {
    return result(
        statusCode: 408, errorMessage: 'Upload timed out after 60 seconds');
  } catch (error) {
    return result(statusCode: 0, errorMessage: error.toString());
  }
}
