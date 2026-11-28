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

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

Future<String> uploadReviewImage(
  BuildContext context,
  String jwtToken,
) async {
  String result(int id, String url) => '$id|$url';

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  final token = jwtToken.trim();
  if (token.isEmpty) {
    showError('Sign in to upload review photos.');
    return result(0, '');
  }
  final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
  if (picked == null) return result(0, '');
  final filename = picked.name;
  final lowerFilename = filename.toLowerCase();
  final mediaType = lowerFilename.endsWith('.png')
      ? MediaType('image', 'png')
      : lowerFilename.endsWith('.webp')
          ? MediaType('image', 'webp')
          : lowerFilename.endsWith('.jpg') || lowerFilename.endsWith('.jpeg')
              ? MediaType('image', 'jpeg')
              : null;
  if (mediaType == null) {
    showError('Choose a JPG, PNG, or WEBP image.');
    return result(0, '');
  }
  late final Uint8List bytes;
  try {
    bytes = await picked.readAsBytes();
  } catch (_) {
    showError('Could not read the selected photo.');
    return result(0, '');
  }
  if (bytes.length > 5 * 1024 * 1024) {
    showError('Choose an image smaller than 5 MB.');
    return result(0, '');
  }

  try {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('https://opticsuit.com/wp-json/opticsuit/v1/review-image'),
    )
      ..headers['Authorization'] = 'Bearer $token'
      ..files.add(http.MultipartFile.fromBytes(
        'image',
        bytes,
        filename: filename,
        contentType: mediaType,
      ));
    final streamed = await request.send();
    final response = await http.Response.fromStream(streamed);
    final body = jsonDecode(response.body);
    if (response.statusCode >= 200 &&
        response.statusCode < 300 &&
        body is Map &&
        body['id'] is num &&
        body['url'] is String) {
      return result((body['id'] as num).toInt(), body['url'] as String);
    }
    final message = body is Map && body['message'] is String
        ? body['message'] as String
        : 'Could not upload photo';
    showError(message);
  } catch (_) {
    showError('Could not upload photo. Check your connection and try again.');
  }
  return result(0, '');
}
