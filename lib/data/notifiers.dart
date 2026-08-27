// ValueNotifier: hold the date
// ValueListenableBuilder: listen to the data (dont need the setstate)
// alternative Riverpod
import 'package:flutter/material.dart';

ValueNotifier<int> selectedPageNotifier = ValueNotifier(0);
ValueNotifier<bool> isDarkModeNotifier = ValueNotifier(true);
