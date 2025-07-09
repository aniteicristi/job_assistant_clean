import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';
import 'package:job_assistant_clean/core/shared/util/extensions/cast_as_extension.dart';
import 'package:job_assistant_clean/features/companies/presentation/routes/companies_route.dart';
import 'package:job_assistant_clean/features/login/presentation/enum/login_form_fields.dart';
import 'package:job_assistant_clean/features/login/presentation/riverpod/notifiers/login_notifier.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final GlobalKey<FormBuilderState> _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginNotifierProvider);
    ref.listen(loginNotifierProvider, (previous, next) {
      if (next case AsyncData()) {
        CompaniesRoute().go(context);
      }
    });

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.base),
            child: FormBuilder(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSizes.sm,
                children: [
                  FormBuilderTextField(
                    name: LoginFormFields.email.name,
                    decoration: const InputDecoration(labelText: 'Email'),
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                      FormBuilderValidators.email(),
                    ]),
                  ),
                  FormBuilderTextField(
                    name: LoginFormFields.password.name,
                    decoration: const InputDecoration(labelText: 'Password'),
                    obscureText: true,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                    ]),
                  ),
                  if (state.hasError)
                    Text(
                      state.error?.as<AppError>()?.message ?? 'Error',
                      style: const TextStyle(color: Colors.red),
                    ),
                  ElevatedButton(
                    onPressed: _saveForm,
                    child: state.isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Login'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _saveForm() {
    if (_formKey.currentState!.saveAndValidate()) {
      final formValue = _formKey.currentState!.value;
      final email = formValue[LoginFormFields.email.name] as String;
      final password = formValue[LoginFormFields.password.name] as String;
      ref.read(loginNotifierProvider.notifier).login(email, password);
    }
  }
}
