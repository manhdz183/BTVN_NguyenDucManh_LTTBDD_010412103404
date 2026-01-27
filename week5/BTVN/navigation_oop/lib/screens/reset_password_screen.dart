import 'package:flutter/material.dart';
import 'package:navigation_oop/models/reset_data.dart';
import 'confirm_screen.dart';

class NewPasswordScreen extends StatefulWidget {
  final String email;
  final String code;

  const NewPasswordScreen({
    super.key,
    required this.email,
    required this.code,
  });

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final passCtrl = TextEditingController();
  bool _isObscured = true;
  bool _isConfirmObscured = true;
  final _formKey = GlobalKey<FormState>();
  final confirmPassCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Image.asset("assets/images/logo.png", height: 60),
            const SizedBox(height: 16),
            const Text(
              "Create new password",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            Form(
              key: _formKey, // GlobalKey<FormState>()
              child: Column(
                children: [
                  TextFormField(
                    controller: passCtrl,
                    obscureText: _isObscured,
                    decoration: inputStyle("Password", Icons.lock).copyWith(
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isObscured ? Icons.visibility : Icons.visibility_off,
                        ),
                        onPressed: () =>
                            setState(() => _isObscured = !_isObscured),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.length < 6) {
                        return 'The password must be at least 6 characters long!';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: confirmPassCtrl, // Bạn nên thêm controller này
                    obscureText: _isConfirmObscured,
                    decoration:
                        inputStyle(
                          "Confirm Password",
                          Icons.lock_outline,
                        ).copyWith(
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isConfirmObscured
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () => setState(
                              () => _isConfirmObscured = !_isConfirmObscured,
                            ),
                          ),
                        ),
                    validator: (value) {
                      if (value != passCtrl.text) {
                        return 'The verification password does not match!';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),

                  primaryButton("Next", () async {
                    // Kiểm tra tất cả validator ở trên
                    if (_formKey.currentState!.validate()) {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ConfirmScreen(
                            data: ResetData(
                              widget.email,
                              widget.code,
                              passCtrl.text,
                            ),
                          ),
                        ),
                      );
                      if (result != null) {
                        // Forward dữ liệu về ForgetPasswordScreen
                        Navigator.pop(context, result);
                      }
                    }
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
