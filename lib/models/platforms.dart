class Platforms {
  final bool _windows;
  final bool _mac;
  final bool _linux;

  factory Platforms.fromMap(Map<String, dynamic> json) => Platforms(
    windows: json["windows"],
    mac: json["mac"],
    linux: json["linux"]
  );

  const Platforms({this._windows = false, this._mac = false, this._linux = false});

  bool get isOnWindows {
    return _windows;
  }

  bool get isOnMac {
    return _mac;
  }

  bool get isOnLinux {
    return _linux;
  }
}