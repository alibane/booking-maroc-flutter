import 'package:flutter/foundation.dart';

/// Build a proxied/encoded URL for use on web when dealing with resources that
/// may have CORS restrictions. On mobile/desktop, this returns the original URL.
String buildNetworkUrl(String url) {
  if (url.trim().isEmpty) return url;
  if (!kIsWeb) return url; // only use proxy on web
  try {
    final uri = Uri.parse(url);
    // include the full URL when encoding so the proxy knows the scheme
    final full = uri.toString();
    final encoded = Uri.encodeComponent(full);
    // images.weserv.nl accepts `https://images.weserv.nl/?url=<encodedURL>`
    return 'https://images.weserv.nl/?url=$encoded';
  } catch (_) {
    return url;
  }
}
