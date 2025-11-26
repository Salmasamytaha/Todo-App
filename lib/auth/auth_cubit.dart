import 'package:flutter_bloc/flutter_bloc.dart';


import 'package:firebase_auth/firebase_auth.dart';

import '../services/auth_services.dart';
import 'auth_state.dart';



class AuthCubit extends Cubit<AuthState> {
  final AuthServices _authService;

  AuthCubit(this._authService) : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      User? user = await _authService.signInWithEmailAndPassword(email, password);

        emit(AuthSuccess(user!));


    }on FirebaseAuthException catch (e) {
      emit(AuthFailure(e.message?? 'Failed to sign in'));
    }
  }

  Future<void> register(String email, String password) async {
    emit(AuthLoading());
    try {
      User? user = await _authService.registerWithEmailAndPassword(email, password);

        emit(AuthSuccess(user!));

    }on FirebaseAuthException catch (e) {
      emit(AuthFailure(e.message?? 'Failed to sign up'));
    }
  }

  Future<void> logout() async {
    await _authService.signOut();
    emit(AuthInitial());
  }
}

