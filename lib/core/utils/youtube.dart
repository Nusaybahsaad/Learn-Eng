/// Extracts the 11-char video id from any common YouTube URL format.
String? extractYoutubeId(String? url) {
  if (url == null) return null;
  final input = url.trim();
  if (RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(input)) return input;

  final uri = Uri.tryParse(input);
  if (uri == null || uri.host.isEmpty) return null;
  final host = uri.host.replaceFirst('www.', '').replaceFirst('m.', '');

  String? candidate;
  if (host == 'youtu.be') {
    candidate = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
  } else if (host.endsWith('youtube.com') ||
      host.endsWith('youtube-nocookie.com')) {
    candidate = uri.queryParameters['v'];
    if (candidate == null && uri.pathSegments.length >= 2) {
      const prefixes = {'embed', 'shorts', 'live', 'v'};
      if (prefixes.contains(uri.pathSegments.first)) {
        candidate = uri.pathSegments[1];
      }
    }
  }
  if (candidate != null && RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(candidate)) {
    return candidate;
  }
  return null;
}
