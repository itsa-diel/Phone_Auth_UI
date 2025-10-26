import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const PhoneAuthUIApp());

class PhoneAuthUIApp extends StatelessWidget {
  const PhoneAuthUIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Phone Auth UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
          bodyLarge: TextStyle(fontSize: 16),
          bodyMedium: TextStyle(fontSize: 14),
        ),
      ),
      home: const PhoneScreen(),
    );
  }
}

class PhoneScreen extends StatefulWidget {
  const PhoneScreen({super.key});
  @override
  State<PhoneScreen> createState() => _PhoneScreenState();
}

class _PhoneScreenState extends State<PhoneScreen> {
  final _controller = TextEditingController();
  bool get _isValid =>
      _controller.text.trim().isNotEmpty && _controller.text.trim().length >= 8;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  OutlineInputBorder get _border => OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  Text('Welcome', style: theme.textTheme.headlineLarge),
                  const SizedBox(height: 12),
                  Text(
                    'Start by entering your phone number to continue',
                    style: theme.textTheme.bodyLarge!
                        .copyWith(color: Colors.black.withOpacity(0.7)),
                  ),
                  const SizedBox(height: 32),
                  Text('Phone Number',
                      style: theme.textTheme.bodyLarge!
                          .copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _controller,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9 +]')),
                    ],
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: '+234 800 000 0000',
                      filled: true,
                      fillColor: Colors.black.withOpacity(0.05),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 18),
                      border: _border,
                      enabledBorder: _border,
                      focusedBorder: _border,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                          _isValid ? Colors.black87 : Colors.grey.shade500,
                        ),
                        foregroundColor:
                            const WidgetStatePropertyAll(Colors.white),
                        shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        )),
                      ),
                      onPressed: _isValid ? () {} : null,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text('Continue'),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_rounded),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Text(
                          'By continuing, you agree to our',
                          style: theme.textTheme.bodyMedium!
                              .copyWith(color: Colors.black.withOpacity(0.7)),
                        ),
                        _LinkText('Terms', onTap: () {}),
                        Text('&',
                            style: theme.textTheme.bodyMedium!
                                .copyWith(color: Colors.black.withOpacity(0.7))),
                        _LinkText('Privacy Policy', onTap: () {}),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LinkText extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const _LinkText(this.text, {required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: const Color(0xFF1976D2), // link blue
              decoration: TextDecoration.underline,
            ),
      ),
    );
  }
}
