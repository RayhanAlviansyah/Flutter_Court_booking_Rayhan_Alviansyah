class FavoriteManager {
  static final List<Map<String, dynamic>> _favorites = [];

  static void toggleFavorite(Map<String, dynamic> court) {
    final exists = _favorites.any((c) => c['name'] == court['name']);
    if (exists) {
      _favorites.removeWhere((c) => c['name'] == court['name']);
    } else {
      _favorites.add(court);
    }
  }

  static bool isFavorite(Map<String, dynamic> court) {
    return _favorites.any((c) => c['name'] == court['name']);
  }

  static List<Map<String, dynamic>> get favorites => _favorites;
}
