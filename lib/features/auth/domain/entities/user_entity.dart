part of '../../auth.dart';

class UserEntity {
  final String id;
  final String email;
  final String namaLengkap;
  final String? photoUrl;
  final String? departemen;
  final String? jabatan;

  const UserEntity({
    required this.id,
    required this.email,
    required this.namaLengkap,
    this.photoUrl,
    this.departemen,
    this.jabatan,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is UserEntity &&
      other.id == id &&
      other.email == email &&
      other.namaLengkap == namaLengkap &&
      other.photoUrl == photoUrl &&
      other.departemen == departemen &&
      other.jabatan == jabatan;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      email.hashCode ^
      namaLengkap.hashCode ^
      photoUrl.hashCode ^
      departemen.hashCode ^
      jabatan.hashCode;
  }
}