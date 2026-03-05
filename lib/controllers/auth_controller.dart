import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:myappshirts/services/firebase_auth_service.dart';

class AuthController extends GetxController {
  final storage = GetStorage();

  final RxBool _isFirstTime = false.obs;
  final RxBool _isLoggedIn = false.obs;
  final Rx<User?> _user = Rx<User?>(null);
  final RxBool _isLoading = false.obs;
  final Rx<Map<String, dynamic>?> _userDocument = Rx<Map<String, dynamic>?>(
    null,
  );

  bool get isFirstTime => _isFirstTime.value;
  bool get isLoggedIn => _isLoggedIn.value;
  User? get user => _user.value;
  bool get isLoading => _isLoading.value;
  String? get userId => _user.value?.email;
  String? get userDisplayName => _user.value?.displayName;
  Map<String, dynamic>? get userDocument => _userDocument.value;
  String? get userName =>
      _userDocument.value?['name'] ?? _user.value?.displayName;
  String? get userPhone => _userDocument.value?['phoneNumber'];
  List<dynamic>? get userAddresses => _userDocument.value?['addresses'] ?? [];
  Map<String, dynamic>? get userPrefernces =>
      _userDocument.value?['preferences'];

  String? get userEmail => _user.value?.email;

  @override
  void onInit() {
    super.onInit();
    _loadAuthStatus();
    _listenToAuthChanges();
  }

  void _loadAuthStatus() {
    _isFirstTime.value = storage.read('isFirstTime') ?? true;
    // check firebase auth state instead of local storage
    _user.value = FirebaseAuth.instance.currentUser;
    _isLoggedIn.value = FirebaseAuthService.isSingedIn;

    // Load user document if user is already singned in
    if (_user.value != null) {
      _loadUserDocument(_user.value!.uid);
    }
  }

  // load user document from Firestore
  Future<void> _loadUserDocument(String uid) async {
    try {
      final userDoc = await FirebaseAuthService.getUserDocument(uid);
      _userDocument.value = userDoc;
    } catch (e) {
      print('Error loading user document: $e');
    }
  }

  void _listenToAuthChanges() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      _user.value = user;
      _isLoggedIn.value = user != null;

      if (user != null) {
        //Loed user document from Firestore
        _loadUserDocument(user.uid);
      } else {
        // Clear user document when singed out
        _userDocument.value = null;
      }
    });
  }

  void setFirstTimeDone() {
    _isFirstTime.value = false;
    storage.write('isFirstTime', false);
  }

  // sing up with email and password
  Future<AuthResult> singUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final result = await FirebaseAuthService.signUpWithEmailAndPassword(
        email: email,
        password: password,
        name: name,
      );

      // If sing up is successful, load document immediately
      if (result.success && result.user != null) {
        // Add a small delay to ensure user Firestore document is fully created
        await Future.delayed(const Duration(milliseconds: 500));
        await _loadUserDocument(result.user!.uid);
      }

      return result;
    } finally {
      _isLoading.value = false;
    }
  }

  // sing in with email and password
  Future<AuthResult> singIn({
    required String email,
    required String password,
  }) async {
    _isLoading.value = true;
    try {
      final result = await FirebaseAuthService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // If sing in is successful, load document immediately
      if (result.success && result.user != null) {
        await _loadUserDocument(result.user!.uid);
      }

      return result;
    } finally {
      _isLoading.value = false;
    }
  }

  // Send password reset email
  Future<AuthResult> sendPasswordResetEmail({required String email}) async {
    _isLoading.value = true;
    try {
      final result = await FirebaseAuthService.sendPasswordResetEmail(
        email: email,
      );
      return result;
    } finally {
      _isLoading.value = false;
    }
  }

  // sing out
  Future<AuthResult> singOut() async {
    _isLoading.value = true;
    try {
      final result = await FirebaseAuthService.singOut();
      return result;
    } finally {
      _isLoading.value = false;
    }
  }

  // Update user profile in Firestore
  Future<bool> updateUserProfile({
    String? name,
    String? phoneNumber,
    String? deteOfBirth,
    String? gender,
    String? profileImageUrl,
  }) async {
    if (_user.value == null) return false;

    _isLoading.value = true;
    try {
      final success = await FirebaseAuthService.updateUserProfile(
        uid: _user.value!.uid,
        name: name,
        phoneNumber: phoneNumber,
        dateOfBirth: deteOfBirth,
        gender: gender,
        profileImageUrl: profileImageUrl,
      );

      if (success) {
        await _loadUserDocument(_user.value!.uid);
      }

      return success;
    } finally {
      _isLoading.value = false;
    }
  }

  // Add User Address
  Future<bool> addUserAddress(Map<String, dynamic> address) async {
    if (_user.value == null) return false;

    _isLoading.value = true;
    try {
      final success = await FirebaseAuthService.addUserAddress(
        uid: _user.value!.uid,
        address: address,
      );

      if (success) {
        // Reload user document to get updated data
        await _loadUserDocument(_user.value!.uid);
      }

      return success;
    } finally {
      _isLoading.value = false;
    }
  }

  // Update User Preferences
  Future<bool> updateUserPreferences(Map<String, dynamic> preferences) async {
    if (_user.value == null) return false;

    _isLoading.value = true;
    try {
      final success = await FirebaseAuthService.updateUserPreferences(
        uid: _user.value!.uid,
        preferences: preferences,
      );

      if (success) {
        // Reload user document to get updated data
        await _loadUserDocument(_user.value!.uid);
      }

      return success;
    } finally {
      _isLoading.value = false;
    }
  }
}
