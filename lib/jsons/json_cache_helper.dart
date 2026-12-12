import 'dart:async';
import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:kids_learn/main.dart';

const String _cachePrefix = 'v2_';

String _stripBom(String raw) =>
    raw.startsWith('\uFEFF') ? raw.substring(1) : raw;

bool _isValidFreshJson(String? raw) {
  if (raw == null || raw.trim().isEmpty) return false;
  // Reject any stale cached payload that still references the old HTTP host.
  if (raw.contains('miracocopepsi.com')) return false;
  return true;
}

/// Fetches JSON from [url] with GetStorage caching (auto-invalidating stale
/// caches) and silent background refresh.
Future<dynamic> fetchCachedJson(String cacheKey, String url) async {
  final key = '$_cachePrefix$cacheKey';
  final cached = box.read<String>(key);
  if (_isValidFreshJson(cached)) {
    unawaited(_refreshJson(key, url));
    return jsonDecode(_stripBom(cached!));
  }

  final response = await http
      .get(Uri.parse(url))
      .timeout(const Duration(seconds: 15));
  final body = _stripBom(response.body);
  if (response.statusCode == 200 && _isValidFreshJson(body)) {
    await box.write(key, body);
  }
  return jsonDecode(body);
}

Future<void> _refreshJson(String key, String url) async {
  try {
    final response = await http
        .get(Uri.parse(url))
        .timeout(const Duration(seconds: 15));
    final body = _stripBom(response.body);
    if (response.statusCode == 200 && _isValidFreshJson(body)) {
      await box.write(key, body);
    }
  } catch (_) {
    // Ignore background refresh errors; cached data is already shown.
  }
}

/// Precaches network images into memory/disk so swiping cards is instantaneous.
void precacheCategoryImages(BuildContext context, Iterable<String?> urls) {
  if (!context.mounted) return;
  for (final url in urls) {
    if (url == null || url.trim().isEmpty) continue;
    unawaited(
      precacheImage(CachedNetworkImageProvider(url), context).catchError((_) {}),
    );
  }
}
