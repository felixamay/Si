import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// App-wide theme mode. Defaults to dark — the cosmic SI look.
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.dark);
