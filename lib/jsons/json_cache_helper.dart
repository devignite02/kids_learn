import 'dart:async';
import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:kids_learn/main.dart';

/// Fetches JSON from [url] with instant GetStorage caching and background refresh.
Future<dynamic> fetchCachedJson(String cacheKey, String url) async {
  final cached = box.read<String>(cacheKey);
  if (cached != null && cached.isNotEmpty) {
    unawaited(_refreshJson(cacheKey, url));
    return jsonDecode(cached);
  }

  final response = await http
      .get(Uri.parse(url))
      .timeout(const Duration(seconds: 15));
  if (response.statusCode == 200 && response.body.isNotEmpty) {
    await box.write(cacheKey, response.body);
  }
  return jsonDecode(response.body);
}

Future<void> _refreshJson(String cacheKey, String url) async {
  try {
    final response = await http
        .get(Uri.parse(url))
        .timeout(const Duration(seconds: 15));
    if (response.statusCode == 200 && response.body.isNotEmpty) {
      await box.write(cacheKey, response.body);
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
