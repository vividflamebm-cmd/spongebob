import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/features/account/account.dart';
import 'package:spongebob/shared/widgets/app_card.dart';
import 'package:spongebob/shared/widgets/gradient_button.dart';

enum _Mode { login, register, reset, manage, delete }

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key, required this.accounts, this.account});
  final Accounts accounts;
  final Account? account;
  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  late _Mode mode = widget.account == null ? _Mode.login : _Mode.manage;
  final email = TextEditingController();
  final password = TextEditingController();
  final form = GlobalKey<FormState>();
  bool busy = false, hidden = true;
  String? error;
  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void switchMode(_Mode next) {
    form.currentState?.reset();
    password.clear();
    setState(() {
      mode = next;
      hidden = true;
      error = null;
    });
  }

  Future<void> submit() async {
    if (busy || !form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() {
      busy = true;
      error = null;
    });
    final address = email.text.trim();
    try {
      switch (mode) {
        case _Mode.login:
          await widget.accounts.signIn(address, password.text);
        case _Mode.register:
          await widget.accounts.register(address, password.text);
        case _Mode.reset:
          await widget.accounts.reset(address);
        case _Mode.manage:
          await widget.accounts.signOut();
        case _Mode.delete:
          await widget.accounts.delete(widget.account!.uid, password.text);
      }
      if (mounted) finish();
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      if (mode == _Mode.reset && e.code == 'user-not-found') {
        finish();
        return;
      }
      setState(
        () => error = switch (e.code) {
          'invalid-email' => 'Enter a valid email address.',
          'weak-password' || 'password-does-not-meet-requirements' =>
            'Choose a stronger password.',
          'email-already-in-use' =>
            'Try signing in or resetting your password.',
          'network-request-failed' => 'Check your connection and try again.',
          'too-many-requests' => 'Please wait a few minutes and try again.',
          'operation-not-allowed' => 'Email sign-in is unavailable.',
          'invalid-credential' ||
          'wrong-password' ||
          'user-not-found' => 'Check your email and password.',
          _ => 'Could not complete this request. Please try again.',
        },
      );
    } catch (_) {
      if (mounted) {
        setState(() => error = 'Could not connect. Please try again.');
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  void finish() {
    if (mode == _Mode.reset) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'If an account exists, check your email for a reset link.',
          ),
        ),
      );
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final title = switch (mode) {
      _Mode.login => 'Sign in',
      _Mode.register => 'Create account',
      _Mode.reset => 'Reset password',
      _Mode.manage => 'Account',
      _Mode.delete => 'Delete account',
    };
    return PopScope(
      canPop: !busy,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.background,
          leading: CloseButton(
            onPressed: busy ? null : () => Navigator.maybePop(context),
          ),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Form(
                key: form,
                child: ListView(
                  padding: const EdgeInsets.all(22),
                  children: [
                    Text(title, style: AppText.display),
                    const SizedBox(height: 12),
                    Text(switch (mode) {
                      _Mode.delete => 'This permanently deletes your readings, household, preferences, saved products and TapLine account. Enter your password to confirm.',
                      _Mode.manage => widget.account!.email,
                      _Mode.reset =>
                        'Enter your account email to request a reset link.',
                      _ => 'Keep your readings, household and saved products in your own account.',
                    }, style: AppText.body),
                    const SizedBox(height: 24),
                    if (mode != _Mode.manage)
                      AppCard(
                        child: AutofillGroup(
                          child: Column(
                            children: [
                              if (mode != _Mode.delete)
                                TextFormField(
                                  controller: email,
                                  enabled: !busy,
                                  keyboardType: TextInputType.emailAddress,
                                  autocorrect: false,
                                  autofillHints: const [AutofillHints.email],
                                  decoration: const InputDecoration(
                                    labelText: 'Email',
                                  ),
                                  validator: (v) =>
                                      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                          .hasMatch(v!.trim())
                                      ? null
                                      : 'Enter a valid email address.',
                                ),
                              if (mode != _Mode.reset)
                                TextFormField(
                                  controller: password,
                                  enabled: !busy,
                                  obscureText: hidden,
                                  autocorrect: false,
                                  enableSuggestions: false,
                                  autofillHints: [
                                    mode == _Mode.register
                                        ? AutofillHints.newPassword
                                        : AutofillHints.password,
                                  ],
                                  decoration: InputDecoration(
                                    labelText: 'Password',
                                    suffixIcon: IconButton(
                                      tooltip: hidden
                                          ? 'Show password'
                                          : 'Hide password',
                                      onPressed: () =>
                                          setState(() => hidden = !hidden),
                                      icon: Icon(
                                        hidden
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                      ),
                                    ),
                                  ),
                                  onFieldSubmitted: (_) => submit(),
                                  validator: (v) => v!.isEmpty
                                      ? 'Enter your password.'
                                      : mode == _Mode.register && v.length < 6
                                      ? 'Use at least 6 characters.'
                                      : null,
                                ),
                            ],
                          ),
                        ),
                      ),
                    if (error != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 18),
                        child: Text(
                          error!,
                          style: AppText.body.copyWith(color: AppColors.danger),
                        ),
                      ),
                    const SizedBox(height: 24),
                    if (busy)
                      const Center(child: CircularProgressIndicator())
                    else ...[
                      if (mode == _Mode.delete)
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.danger,
                          ),
                          onPressed: submit,
                          child: const Text('Permanently delete account'),
                        )
                      else
                        GradientButton(
                          label: mode == _Mode.manage
                              ? 'Sign out'
                              : mode == _Mode.reset
                              ? 'Send reset link'
                              : title,
                          onPressed: submit,
                        ),
                      if (mode == _Mode.login) ...[
                        TextButton(
                          onPressed: () => switchMode(_Mode.register),
                          child: const Text('Create account'),
                        ),
                        TextButton(
                          onPressed: () => switchMode(_Mode.reset),
                          child: const Text('Forgot password?'),
                        ),
                      ] else if (mode == _Mode.manage)
                        TextButton(
                          onPressed: () => switchMode(_Mode.delete),
                          child: const Text(
                            'Delete account',
                            style: TextStyle(color: AppColors.danger),
                          ),
                        )
                      else
                        TextButton(
                          onPressed: () => switchMode(
                            mode == _Mode.delete ? _Mode.manage : _Mode.login,
                          ),
                          child: Text(
                            mode == _Mode.delete ? 'Cancel' : 'Back to sign in',
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
