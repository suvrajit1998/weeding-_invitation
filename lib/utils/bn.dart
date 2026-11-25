const _digits = '০১২৩৪৫৬৭৮৯';

/// Converts every ASCII digit in [s] to a Bengali digit.
String bnDigits(String s) => s.split('').map((c) {
      final i = int.tryParse(c);
      return i == null ? c : _digits[i];
    }).join();

/// Two-digit zero-padded Bengali number, e.g. 5 -> ০৫.
String bn2(int n) => bnDigits(n.toString().padLeft(2, '0'));
