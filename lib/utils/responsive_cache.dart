import 'dart:collection';

/// High-performance caching layer for responsive calculations
/// Automatically clears cache when device orientation or size changes
class ResponsiveCache {
  static final Map<String, dynamic> _cache = HashMap();
  static String? _lastCacheKey;

  /// Generate a cache key based on device dimensions and orientation
  static String _generateCacheKey(
      double width, double height, String orientation) {
    return '${width.toStringAsFixed(1)}_${height.toStringAsFixed(1)}_$orientation';
  }

  /// Get cached value or compute and cache it
  static T getOrCompute<T>(
    String key,
    T Function() compute, {
    required double width,
    required double height,
    required String orientation,
  }) {
    final cacheKey = _generateCacheKey(width, height, orientation);

    // Clear cache if device dimensions changed
    if (_lastCacheKey != null && _lastCacheKey != cacheKey) {
      clear();
    }
    _lastCacheKey = cacheKey;

    final fullKey = '${cacheKey}_$key';

    if (_cache.containsKey(fullKey)) {
      return _cache[fullKey] as T;
    }

    final value = compute();
    _cache[fullKey] = value;
    return value;
  }

  /// Clear all cached values
  static void clear() {
    _cache.clear();
  }

  /// Get cache statistics for debugging
  static Map<String, dynamic> getStats() {
    return {
      'size': _cache.length,
      'lastKey': _lastCacheKey,
      'keys': _cache.keys.take(10).toList(),
    };
  }

  /// Check if cache contains a key
  static bool contains(String key) {
    return _cache.containsKey(key);
  }

  /// Remove specific key from cache
  static void remove(String key) {
    _cache.remove(key);
  }
}
