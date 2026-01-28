part of '../../auth.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
    required super.namaLengkap,
    super.photoUrl,
    super.departemen,
    super.jabatan,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      namaLengkap: json['namaLengkap']?.toString() ?? json['displayName']?.toString() ?? '',
      photoUrl: json['photoUrl']?.toString() ?? json['photoURL']?.toString(),
      departemen: json['departemen']?.toString(),
      jabatan: json['jabatan']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'namaLengkap': namaLengkap,
      'photoUrl': photoUrl,
      'departemen': departemen,
      'jabatan': jabatan,
    };
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      email: email,
      namaLengkap: namaLengkap,
      photoUrl: photoUrl,
      departemen: departemen,
      jabatan: jabatan,
    );
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? namaLengkap,
    String? photoUrl,
    String? departemen,
    String? jabatan,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      namaLengkap: namaLengkap ?? this.namaLengkap,
      photoUrl: photoUrl ?? this.photoUrl,
      departemen: departemen ?? this.departemen,
      jabatan: jabatan ?? this.jabatan,
    );
  }
}