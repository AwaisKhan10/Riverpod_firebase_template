import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:furry_care/core/view_model/base_view_model.dart';

class SignInViewModel extends BaseViewModel {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool passswordVisibilty = true;

  void togglePasswordVisibility() {
    passswordVisibilty = !passswordVisibilty;
    notifyListeners();
  }
}

final signInViewModelProvider =
    ChangeNotifierProvider.autoDispose<SignInViewModel>((ref) {
  final viewModel = SignInViewModel();
  ref.onDispose(() {
    viewModel.emailController.dispose();
    viewModel.passwordController.dispose();
  });
  return viewModel;
});
