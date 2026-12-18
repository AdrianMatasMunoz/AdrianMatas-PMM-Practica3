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

  @override
  String toString() {
    String platforms = "";

    if(_windows) platforms += "Windows, ";
    if(_mac) platforms += "Mac, ";
    if(_linux) platforms += "Linux";

    if(platforms.isEmpty) {
      platforms = "No platforms available";
    } else if(platforms.endsWith(", ")) {
      platforms = platforms.substring(0, platforms.length-2);
    }

    return platforms;
  }
}