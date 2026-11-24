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

import 'dart:typed_data';

import 'package:flutter/material.dart';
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
    final uri = Uri.parse('https://opticsuit.com/api/upload.php');
    final request = http.MultipartRequest('POST', uri)
      ..headers['Authorization'] = 'Bearer $token'
      ..files.add(
        http.MultipartFile.fromBytes(
          'file',
          Uint8List.fromList(bytes),
          filename: (selectedFile.name?.trim().isNotEmpty ?? false)
              ? selectedFile.name!.trim()
              : 'prescription',
          contentType: selectedFile.name?.toLowerCase().endsWith('.jpg') ==
                      true ||
                  selectedFile.name?.toLowerCase().endsWith('.jpeg') == true
              ? MediaType('image', 'jpeg')
              : selectedFile.name?.toLowerCase().endsWith('.png') == true
                  ? MediaType('image', 'png')
                  : selectedFile.name?.toLowerCase().endsWith('.pdf') == true
                      ? MediaType('application', 'pdf')
                      : null,
        ),
      );

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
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
        fileId: fileId.trim(),
      );
    }
    return result(
        statusCode: response.statusCode, errorMessage: safeServerMessage);
  } catch (error) {
    return result(errorMessage: error.toString());
  }
}
