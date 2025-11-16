class UserModel {
  final String id;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final String authType;
  final bool isGuest;
  
  UserModel({
    required this.id,
    this.email,
    this.displayName,
    this.photoUrl,
    required this.authType,
    this.isGuest = false,
  });
  
  factory UserModel.fromFirebase(dynamic user, String authType) {
    return UserModel(
      id: user.uid,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoURL,
      authType: authType,
      isGuest: false,
    );
  }
  
  factory UserModel.guest() {
    return UserModel(
      id: 'guest_${DateTime.now().millisecondsSinceEpoch}',
      email: null,
      displayName: 'Guest User',
      photoUrl: null,
      authType: 'guest',
      isGuest: true,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'authType': authType,
      'isGuest': isGuest,
    };
  }
  
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'],
      displayName: json['displayName'],
      photoUrl: json['photoUrl'],
      authType: json['authType'],
      isGuest: json['isGuest'] ?? false,
    );
  }
}
