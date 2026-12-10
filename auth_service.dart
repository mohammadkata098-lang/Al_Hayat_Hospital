enum UserRole {
  admin,
  accountant,
  staff,
}

class AppUser {
  final String id;
  final String name;
  final String email;
  final UserRole role;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  bool get canManageDoctors =>
      role == UserRole.admin || role == UserRole.staff;

  bool get canManagePatients =>
      role == UserRole.admin || role == UserRole.staff;

  bool get canManageAppointments =>
      role == UserRole.admin || role == UserRole.staff;

  bool get canViewAccounting =>
      role == UserRole.admin || role == UserRole.accountant;

  bool get canManageEmployees =>
      role == UserRole.admin;
}

class AuthService {
  AppUser? currentUser;

  bool get isLoggedIn => currentUser != null;

  bool get isAdmin =>
      currentUser?.role == UserRole.admin;

  bool get isAccountant =>
      currentUser?.role == UserRole.accountant;

  bool get isStaff =>
      currentUser?.role == UserRole.staff;

  void logout() {
    currentUser = null;
  }
}
