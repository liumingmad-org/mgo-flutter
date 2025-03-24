import 'dart:async';

import 'package:flutter/material.dart';

class ToastUtils {
  static void showMacOSToast(BuildContext context, String message) {
    final overlay = Overlay.of(context);
    final overlayEntry = OverlayEntry(
      builder:
          (context) => Align(
            alignment: Alignment(0, 0.8),
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.black87.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [BoxShadow(blurRadius: 10)], // macOS 风格阴影
                ),
                child: Text(
                  message,
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
            ),
          ),
    );

    overlay.insert(overlayEntry);
    Timer(Duration(seconds: 2), () => overlayEntry.remove());
  }
}
