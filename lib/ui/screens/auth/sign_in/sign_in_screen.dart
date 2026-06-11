import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:furry_care/core/constants/colors.dart';
import 'package:furry_care/core/constants/text_field_decoration.dart';
import 'package:furry_care/core/constants/text_style.dart';
import 'package:furry_care/core/enums/view_state.dart';
import 'package:furry_care/core/other/screen_utils.dart';
import 'package:furry_care/ui/custom_widgets/routes/navigation_from_right.dart';
import 'package:furry_care/ui/screens/auth/sign_in/sign_view_model.dart';
import 'package:furry_care/ui/screens/auth/sign_up/sign_up_screen.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import '../../../custom_widgets/buttons/custom_button.dart';

class SignInScreen extends ConsumerWidget {
  SignInScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final model = ref.watch(signInViewModelProvider);

    return ModalProgressHUD(
      inAsyncCall: model.state == ViewState.busy,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(
            top: 60,
            left: 25,
            right: 25,
          ),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.vertical,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Sign In",
                    style: style16,
                  ),
                  Text(
                    "Please Login to your account!",
                    style: style16,
                  ),
                  SizedBox(
                    height: 25.h,
                  ),
                  TextFormField(
                    maxLines: 1,
                    minLines: 1,
                    obscureText: false,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (val) {
                      if (!val!.isEmail) {
                        return "Please enter email";
                      } else {
                        return null;
                      }
                    },
                    onChanged: (val) {
                      // model.signInBody.email = val;
                    },
                    keyboardType: TextInputType.emailAddress,
                    decoration: authFieldDecoration.copyWith(
                        hintText: "Enter email address"),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    maxLines: 1,
                    minLines: 1,
                    inputFormatters: [
                      FilteringTextInputFormatter.deny(RegExp(r"\s\b|\b\s")),
                    ],
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (val) {
                      if (val!.trim().isEmpty) {
                        return "Please enter password";
                      } else if (val.trim().length < 7) {
                        return "Password length must be greater than 7 characters";
                      } else {
                        return null;
                      }
                    },
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: model.passswordVisibilty,
                    onChanged: (val) {
                      // model.signInBody.password = val;
                    },
                    decoration: authFieldDecoration.copyWith(
                      hintText: "Enter password",
                      suffixIcon: GestureDetector(
                        onTap: model.togglePasswordVisibility,
                        child: Icon(
                          model.passswordVisibilty
                              ? Icons.visibility_off
                              : Icons.visibility,
                          size: 18,
                          color: borderColor,
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: TextButton(
                        onPressed: () {
                          FocusScope.of(context).unfocus();
                        },
                        child: Text(
                          "Forgot Password?",
                          style: style16.copyWith(color: borderColor),
                        )),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomButton(
                            text: "Sign In",
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              if (_formKey.currentState!.validate()) {
                                // model.setState(ViewState.busy);
                                // await model.signIn(context);
                                // model.setState(ViewState.idle);
                              }
                            },
                            textColor: borderColor),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "New here?",
                              style: style16.copyWith(
                                  fontWeight: FontWeight.w400),
                            ),
                            TextButton(
                              onPressed: () {
                                FocusScope.of(context).unfocus();
                                Navigator.pushReplacement(
                                    context,
                                    NavigationFromRightRoute(
                                        page: SignUpScreen()));
                              },
                              child: Text(
                                "Sign Up",
                                style: style16.copyWith(
                                  color: borderColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
