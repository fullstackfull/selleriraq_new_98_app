import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// A debug and a profile build lay a manifest of their own over the app's. One that names another package than the app's namespace is
/// refused when the two are laid together, and no such build comes out: it named the app this one was copied from.
void main() {
  final String namespace = RegExp(r'namespace\s*=\s*"([^"]+)"')
      .firstMatch(File('android/app/build.gradle.kts').readAsStringSync())!
      .group(1)!;

  for (final String build in <String>['debug', 'profile']) {
    test('the manifest of the $build build names no other package', () {
      final String manifest =
          File('android/app/src/$build/AndroidManifest.xml').readAsStringSync();

      expect(
          RegExp(r'package="([^"]*)"').firstMatch(manifest)?.group(1) ??
              namespace,
          namespace);
    });
  }
}
