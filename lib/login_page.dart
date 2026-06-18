import 'package:flutter/material.dart';
import 'package:localization/generated/app_localizations.dart';
import 'package:localization/generated/app_localizations.dart';
import 'package:localization/language_provider.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  void initState() {
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          DropdownMenu(
            onSelected: (value){
              context.read<LanguageProvider>().changeLanguage(languageCode: value);

            },
            initialSelection: context.watch<LanguageProvider>().selectedLocale.languageCode,
            dropdownMenuEntries: LanguageProvider().languages.map((language) {
              return DropdownMenuEntry(
                value: language['locale'],
                label: language['name'],
              );
            }).toList(),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 60),

              Icon(Icons.lock_outline, size: 80),

              SizedBox(height: 24),

              Text(
                AppLocalizations.of(context)!.welcomeBack,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 8),

              Text(
                AppLocalizations.of(context)!.signInToContinue,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),

              SizedBox(height: 40),

              TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.email,
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 16),

              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.password,
                  prefixIcon: Icon(Icons.lock_outline),
                  suffixIcon: Icon(Icons.visibility_off_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 12),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(AppLocalizations.of(context)!.forgotPassword),
                ),
              ),

              SizedBox(height: 12),

              SizedBox(
                height: 55,
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    AppLocalizations.of(context)!.login,
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),

              SizedBox(height: 32),

              Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(AppLocalizations.of(context)!.or),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              SizedBox(height: 24),

              _SocialButton(
                icon: Icons.g_mobiledata,
                text: AppLocalizations.of(context)!.continueWithGoogle,
                onTap: () {},
              ),

              SizedBox(height: 12),

              _SocialButton(
                icon: Icons.facebook,
                text: AppLocalizations.of(context)!.continueWithFacebook,
                onTap: () {},
              ),

              SizedBox(height: 12),

              _SocialButton(
                icon: Icons.alternate_email,
                text: AppLocalizations.of(context)!.continueWithTwitter,
                onTap: () {},
              ),

              SizedBox(height: 32),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(AppLocalizations.of(context)!.dontHaveAnAccount),
                  TextButton(
                    onPressed: () {},
                    child: Text(AppLocalizations.of(context)!.signUp),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  _SocialButton({required this.icon, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(text),
      ),
    );
  }
}
