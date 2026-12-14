import 'package:url_launcher/url_launcher.dart';

/// Opens [url].
/// - `mailto:` and `tel:` open in place, so the browser hands them to the
///   mail or phone app.
/// - Everything else opens in a new tab. A relative path such as the résumé
///   PDF is resolved against the current page first.
Future<bool> openLink(String url) async {
  var uri = Uri.parse(url);
  if (!uri.hasScheme) uri = Uri.base.resolveUri(uri);
  final inPlace = uri.scheme == 'mailto' || uri.scheme == 'tel';
  try {
    return await launchUrl(
      uri,
      mode: LaunchMode.platformDefault,
      webOnlyWindowName: inPlace ? '_self' : '_blank',
    );
  } catch (_) {
    return false;
  }
}
