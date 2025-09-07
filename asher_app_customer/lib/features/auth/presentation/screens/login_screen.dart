import 'package:asher_app_customer/core/helpers/validators.dart';
import 'package:asher_app_customer/custom_widgets/custom_text_form_field.dart';
import 'package:asher_app_customer/features/auth/presentation/blocs/auth_cubit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void showLoginScreen(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withOpacity(0.6),
    isDismissible: true,
    enableDrag: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
    ),
    builder: (context) {
      return const _LoginSheetContent();
    },
    
  );
}

class _LoginSheetContent extends StatefulWidget {
  const _LoginSheetContent();

  @override
  State<_LoginSheetContent> createState() => _LoginSheetContentState();
}

class _LoginSheetContentState extends State<_LoginSheetContent>
    with SingleTickerProviderStateMixin {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
        );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return SlideTransition(
          position: _slideAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Material(
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: BlocBuilder<AuthCubitCubit, AuthCubitState>(
                    builder: (context, state) {
                      return AnimatedSwitcher(
                        duration: const Duration(milliseconds: 500),
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: SizeTransition(
                              sizeFactor: animation,
                              axisAlignment: 1.0,
                              child: child,
                            ),
                          );
                        },
                        child: state is AuthSendingOtp
                            ? Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(height: 20),
                                  CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Color(0xFFE2652B),
                                    ),
                                    strokeWidth: 3,
                                  ),
                                  SizedBox(height: 20),
                                  Text(
                                    "تتم المعالجة ...",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                ],
                              )
                            : state is AuthOtpSendSuccess
                            ? _buildOtpView()
                            : _buildPhoneView(),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPhoneView() {
    return Column(
      key: const ValueKey("phoneView"),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Drag handle
        Center(
          child: Container(
            width: 60,
            height: 5,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),

        // Title
        const Text(
          "تسجل دخول رقم الجوال",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF333333),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "ادخل رقم جوالك للاستمرار",
          style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 24),

        // Phone input field
        CustomTextFormField(
          textInputType: TextInputType.phone,
          hint: '05xxxxxxxx',
          validator: Validators.passwordValidator,
          isEnabled: true,
          prefix: Icons.phone_rounded,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
        ),
        const SizedBox(height: 24),

        // Continue button
        SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE2652B),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 0,
              shadowColor: Colors.transparent,
            ),
            onPressed: () => context.read<AuthCubitCubit>().sendOtpCubit(),
            child: const Text(
              "تحقق",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),

        // Privacy policy text
        const SizedBox(height: 24),
        Center(
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              children: const [
                TextSpan(text: "بالمتابعة، فإنك توافق على "),
                TextSpan(
                  text: "شروط الخدمة",
                  style: TextStyle(
                    color: Color(0xFFE2652B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextSpan(text: " و "),
                TextSpan(
                  text: "سياسة الخصوصية",
                  style: TextStyle(
                    color: Color(0xFFE2652B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOtpView() {
    return Column(
      key: const ValueKey("otpView"),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Drag handle
        Center(
          child: Container(
            width: 60,
            height: 5,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),

        // Back button
        GestureDetector(
          onTap: () {
            context.read<AuthCubitCubit>().initialState();
          },
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_back_rounded,
              size: 20,
              color: Colors.black54,
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Title
        const Text(
          "رمز التحقق",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF333333),
          ),
        ),
        const SizedBox(height: 8),
        RichText(
          text: TextSpan(
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            children: [
              const TextSpan(text: "ادخل 6 ارقام المرسله لك "),
              // TextSpan(
              //   text: "+1 ${_phoneController.text}",
              //   style: const TextStyle(
              //     color: Color(0xFFE2652B),
              //     fontWeight: FontWeight.w500,
              //   ),
              // ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        CustomTextFormField(
          controller: _otpController,
          textInputType: TextInputType.number,
          hint: 'xxxxxx',
          validator: Validators.otpValidator,
          isEnabled: true,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(6),
          ],
          lable: 'رمز التحقق',
          prefix: Icons.lock_rounded,
        ),
        // OTP input field
        const SizedBox(height: 16),

        // Resend code option
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              "لم يصلك الرمز ؟ ",
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            TextButton(
              onPressed: () {
                context.read<AuthCubitCubit>().sendOtpCubit();
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.only(left: 8),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                "إعادة ارسال",
                style: TextStyle(
                  color: Color(0xFFE2652B),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Verify button
        SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE2652B),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 0,
              shadowColor: Colors.transparent,
            ),
            onPressed: () {
              onPressed:
              () => context.read<AuthCubitCubit>().sendOtpCubit();
            },
            child: const Text(
              "دخول",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}
