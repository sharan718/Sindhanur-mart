import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:sindhanur_mart/core/constants/app_constants.dart';
import 'package:sindhanur_mart/core/services/auth_service.dart';
import 'package:sindhanur_mart/models/user_model.dart';

enum AuthState { initial, loading, otpSent, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  AuthState _state = AuthState.initial;
  UserModel? _currentUser;
  String? _verificationId;
  String? _errorMessage;

  AuthState get state => _state;
  UserModel? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _state == AuthState.authenticated;

  void _setState(AuthState state) {
    _state = state;
    notifyListeners();
  }

  Future<void> checkAuthState() async {
    final user = _authService.currentUser;
    if (user != null) {
      _currentUser = await _authService.getUserData(user.uid);
      if (_currentUser != null) {
        _setState(AuthState.authenticated);
      } else {
        _setState(AuthState.unauthenticated);
      }
    } else {
      _setState(AuthState.unauthenticated);
    }
  }

  Future<void> sendOTP(String phoneNumber) async {
    _setState(AuthState.loading);
    _errorMessage = null;

    await _authService.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _handleCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        _errorMessage = e.message ?? 'Verification failed';
        _setState(AuthState.error);
      },
      codeSent: (String verificationId, int? resendToken) {
        _verificationId = verificationId;
        _setState(AuthState.otpSent);
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        _verificationId = verificationId;
      },
    );
  }

  Future<void> verifyOTP(String otp) async {
    if (_verificationId == null) {
      _errorMessage = 'Please request OTP first';
      _setState(AuthState.error);
      return;
    }

    _setState(AuthState.loading);
    _errorMessage = null;

    try {
      final userCredential =
          await _authService.signInWithOTP(_verificationId!, otp);
      await _handleCredential(null, userCredential: userCredential);
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message ?? 'Invalid OTP';
      _setState(AuthState.error);
    }
  }

  Future<void> _handleCredential(PhoneAuthCredential? credential,
      {UserCredential? userCredential}) async {
    try {
      final result = userCredential ??
          await FirebaseAuth.instance.signInWithCredential(credential!);

      final uid = result.user!.uid;
      final isNew = await _authService.isNewUser(uid);

      if (isNew) {
        final newUser = UserModel(
          uid: uid,
          name: '',
          phone: result.user!.phoneNumber?.replaceFirst('+91', '') ?? '',
          role: AppConstants.roleUser,
          createdAt: DateTime.now(),
        );
        await _authService.createUser(newUser);
        _currentUser = newUser;
      } else {
        _currentUser = await _authService.getUserData(uid);
      }

      _setState(AuthState.authenticated);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(AuthState.error);
    }
  }

  Future<void> updateUserProfile({
    required String name,
    String? email,
    String? address,
  }) async {
    if (_currentUser == null) return;

    final data = <String, dynamic>{
      'name': name,
    };
    if (email != null && email.isNotEmpty) data['email'] = email;
    if (address != null && address.isNotEmpty) data['address'] = address;

    await _authService.updateUser(_currentUser!.uid, data);
    _currentUser = _currentUser!.copyWith(
      name: name,
      email: email ?? _currentUser!.email,
      address: address ?? _currentUser!.address,
    );
    notifyListeners();
  }

  Future<void> signOut() async {
    await _authService.signOut();
    _currentUser = null;
    _verificationId = null;
    _setState(AuthState.unauthenticated);
  }
}
