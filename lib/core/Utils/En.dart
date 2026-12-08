/// Google Places API key, injected at build time (never committed; public repo):
///   --dart-define=GOOGLE_API_KEY=...
/// Restrict the key in Google Cloud to the Places API and the app's
/// package name + signing SHA-1.
const String GOOGLE_API_KEY = String.fromEnvironment('GOOGLE_API_KEY');
