import 'package:flutter/material.dart';
import '../models/device_data.dart';
import '../config/responsive_master_config.dart';
import '../utils/responsive_cache.dart';

/// Debug overlay for ResponsiveMaster
/// Shows device information and responsive values in real-time
class ResponsiveMasterDebugOverlay extends StatefulWidget {
  final Widget child;
  final bool enabled;

  const ResponsiveMasterDebugOverlay({
    super.key,
    required this.child,
    this.enabled = false,
  });

  @override
  State<ResponsiveMasterDebugOverlay> createState() =>
      _ResponsiveMasterDebugOverlayState();
}

class _ResponsiveMasterDebugOverlayState
    extends State<ResponsiveMasterDebugOverlay> {
  bool _showOverlay = false;

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) {
      return widget.child;
    }

    return Stack(
      children: [
        widget.child,
        if (_showOverlay) _buildDebugPanel(),
        _buildToggleButton(),
      ],
    );
  }

  Widget _buildToggleButton() {
    return Positioned(
      bottom: 16,
      right: 16,
      child: FloatingActionButton(
        mini: true,
        backgroundColor: Colors.deepPurple,
        onPressed: () {
          setState(() {
            _showOverlay = !_showOverlay;
          });
        },
        child: Icon(
          _showOverlay ? Icons.close : Icons.bug_report,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildDebugPanel() {
    final config = ResponsiveMasterConfig.instance;
    final cacheStats = ResponsiveCache.getStats();

    return Positioned(
      top: MediaQuery.of(context).padding.top + 16,
      left: 16,
      right: 16,
      child: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(12),
        color: Colors.black87,
        child: Container(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTitle('🎯 ResponsiveMaster Debug Panel'),
                const SizedBox(height: 16),
                _buildSection('📱 Device Info', [
                  _buildRow('Type', DeviceData.deviceType.toString()),
                  _buildRow('Screen Type', DeviceData.screenType.toString()),
                  _buildRow('Orientation', DeviceData.orientation.toString()),
                ]),
                const Divider(color: Colors.white24),
                _buildSection('📐 Dimensions', [
                  _buildRow(
                      'Width', '${DeviceData.width.toStringAsFixed(1)} px'),
                  _buildRow(
                      'Height', '${DeviceData.height.toStringAsFixed(1)} px'),
                  _buildRow('Width (Safe)',
                      '${DeviceData.widthSafe.toStringAsFixed(1)} px'),
                  _buildRow('Height (Safe)',
                      '${DeviceData.heightSafe.toStringAsFixed(1)} px'),
                ]),
                const Divider(color: Colors.white24),
                _buildSection('🔒 Safe Area', [
                  _buildRow(
                      'Top', '${DeviceData.safeAreaTop.toStringAsFixed(1)} px'),
                  _buildRow('Bottom',
                      '${DeviceData.safeAreaBottom.toStringAsFixed(1)} px'),
                  _buildRow('Left',
                      '${DeviceData.safeAreaLeft.toStringAsFixed(1)} px'),
                  _buildRow('Right',
                      '${DeviceData.safeAreaRight.toStringAsFixed(1)} px'),
                ]),
                const Divider(color: Colors.white24),
                _buildSection('⚙️ Display Properties', [
                  _buildRow(
                      'Pixel Ratio', DeviceData.pixelRatio.toStringAsFixed(2)),
                  _buildRow('Aspect Ratio',
                      DeviceData.aspectRatio.toStringAsFixed(2)),
                  _buildRow('Text Scale',
                      DeviceData.textScaleFactor.toStringAsFixed(2)),
                  _buildRow('RTL Mode', DeviceData.isRTL ? 'Yes' : 'No'),
                ]),
                const Divider(color: Colors.white24),
                _buildSection('🎚️ Breakpoints', [
                  _buildRow('Mobile',
                      '< ${config.mobileBreakpoint.toStringAsFixed(0)}'),
                  _buildRow('Tablet',
                      '${config.mobileBreakpoint.toStringAsFixed(0)} - ${config.tabletBreakpoint.toStringAsFixed(0)}'),
                  _buildRow('Desktop',
                      '>= ${config.desktopBreakpoint.toStringAsFixed(0)}'),
                ]),
                const Divider(color: Colors.white24),
                _buildSection('💾 Cache Stats', [
                  _buildRow('Cached Items', cacheStats['size'].toString()),
                  _buildRow(
                      'Cache Key', cacheStats['lastKey']?.toString() ?? 'N/A'),
                ]),
                const Divider(color: Colors.white24),
                _buildSection('⚙️ Configuration', [
                  _buildRow('Safe Area',
                      config.includeSafeArea ? 'Enabled' : 'Disabled'),
                  _buildRow('Text Scaling',
                      config.respectTextScaleFactor ? 'Enabled' : 'Disabled'),
                  _buildRow(
                      'Caching', config.enableCaching ? 'Enabled' : 'Disabled'),
                  if (config.designWidth != null)
                    _buildRow(
                        'Design Width', config.designWidth!.toStringAsFixed(0)),
                  if (config.designHeight != null)
                    _buildRow('Design Height',
                        config.designHeight!.toStringAsFixed(0)),
                ]),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.greenAccent,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        ...children,
      ],
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// Helper class for debug utilities
class ResponsiveMasterDebug {
  /// Print device information to console
  static void printDeviceInfo() {
    debugPrint('═══════════════════════════════════════');
    debugPrint('🎯 ResponsiveMaster Device Information');
    debugPrint('═══════════════════════════════════════');
    debugPrint('📱 Device Type: ${DeviceData.deviceType}');
    debugPrint('📱 Screen Type: ${DeviceData.screenType}');
    debugPrint('🔄 Orientation: ${DeviceData.orientation}');
    debugPrint('📐 Width: ${DeviceData.width.toStringAsFixed(1)} px');
    debugPrint('📐 Height: ${DeviceData.height.toStringAsFixed(1)} px');
    debugPrint(
        '📐 Width (Safe): ${DeviceData.widthSafe.toStringAsFixed(1)} px');
    debugPrint(
        '📐 Height (Safe): ${DeviceData.heightSafe.toStringAsFixed(1)} px');
    debugPrint(
        '🔒 Safe Area Top: ${DeviceData.safeAreaTop.toStringAsFixed(1)} px');
    debugPrint(
        '🔒 Safe Area Bottom: ${DeviceData.safeAreaBottom.toStringAsFixed(1)} px');
    debugPrint('⚙️ Pixel Ratio: ${DeviceData.pixelRatio.toStringAsFixed(2)}');
    debugPrint('⚙️ Aspect Ratio: ${DeviceData.aspectRatio.toStringAsFixed(2)}');
    debugPrint(
        '⚙️ Text Scale: ${DeviceData.textScaleFactor.toStringAsFixed(2)}');
    debugPrint('⚙️ RTL Mode: ${DeviceData.isRTL}');
    debugPrint('═══════════════════════════════════════');
  }

  /// Print cache statistics
  static void printCacheStats() {
    final stats = ResponsiveCache.getStats();
    debugPrint('═══════════════════════════════════════');
    debugPrint('💾 ResponsiveMaster Cache Statistics');
    debugPrint('═══════════════════════════════════════');
    debugPrint('Cached Items: ${stats['size']}');
    debugPrint('Last Cache Key: ${stats['lastKey']}');
    debugPrint('═══════════════════════════════════════');
  }

  /// Clear cache and print confirmation
  static void clearCache() {
    ResponsiveCache.clear();
    debugPrint('🗑️ ResponsiveMaster cache cleared');
  }
}
