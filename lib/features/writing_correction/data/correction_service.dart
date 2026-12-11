import 'dart:convert';

import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../../core/constants/app_constants.dart';
import '../../../core/data/firebase_providers.dart';
import '../domain/correction.dart';

/// Thrown when the correction service cannot be reached (FR-7.8.4).
class CorrectionUnavailable implements Exception {
  const CorrectionUnavailable([this.cause]);
  final Object? cause;

  @override
  String toString() => 'CorrectionUnavailable($cause)';
}

/// ICorrection – checks English text and returns the detected errors.
/// Only the answer text is sent, without personal data (NFR-5).
abstract interface class CorrectionService {
  Future<CorrectionResult> check(String text);
}

List<CorrectionError> _parseMatches(Object? json) {
  final map = (json as Map).cast<String, dynamic>();
  final matches = (map['matches'] as List? ?? const []);
  return [
    for (final m in matches)
      CorrectionError.fromLanguageTool((m as Map).cast<String, dynamic>()),
  ];
}

/// Preferred: calls the `checkText` Cloud Function, which proxies
/// LanguageTool and keeps the API key on the server (SRS §9).
class CloudFunctionCorrectionService implements CorrectionService {
  CloudFunctionCorrectionService(this._functions);

  final FirebaseFunctions _functions;

  @override
  Future<CorrectionResult> check(String text) async {
    try {
      final result = await _functions
          .httpsCallable(
            AppConstants.correctionFunctionName,
            options: HttpsCallableOptions(timeout: const Duration(seconds: 30)),
          )
          .call<Object?>({'text': text, 'language': 'en-US'});
      return CorrectionResult(
        errors: _parseMatches(result.data),
        wordCount: CorrectionResult.countWords(text),
      );
    } on FirebaseFunctionsException catch (e) {
      throw CorrectionUnavailable(e);
    } catch (e) {
      throw CorrectionUnavailable(e);
    }
  }
}

/// Fallback: calls the public LanguageTool API directly (rate limited).
class DirectLanguageToolService implements CorrectionService {
  DirectLanguageToolService([http.Client? client])
    : _client = client ?? http.Client();

  final http.Client _client;

  @override
  Future<CorrectionResult> check(String text) async {
    try {
      final res = await _client
          .post(
            AppConstants.languageToolUrl,
            headers: {'Accept': 'application/json'},
            body: {'text': text, 'language': 'en-US'},
          )
          .timeout(const Duration(seconds: 30));
      if (res.statusCode != 200) {
        throw CorrectionUnavailable('HTTP ${res.statusCode}');
      }
      return CorrectionResult(
        errors: _parseMatches(jsonDecode(res.body)),
        wordCount: CorrectionResult.countWords(text),
      );
    } on CorrectionUnavailable {
      rethrow;
    } catch (e) {
      throw CorrectionUnavailable(e);
    }
  }
}

final correctionServiceProvider = Provider<CorrectionService>(
  (ref) => AppConstants.useCorrectionCloudFunction
      ? CloudFunctionCorrectionService(ref.watch(functionsProvider))
      : DirectLanguageToolService(),
);
