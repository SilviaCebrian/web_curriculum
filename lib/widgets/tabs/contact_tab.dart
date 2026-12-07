import 'package:flutter/material.dart';
import 'package:curriculum_web/theme/my_theme.dart';
import 'package:curriculum_web/l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:emailjs/emailjs.dart' as emailjs;
import 'package:curriculum_web/utils/helpers.dart' as helper;

//https://dashboard.emailjs.com/admin/templates/em0l598
// Para mandar los _emailForm se utiliza el servicio de emailjs con 200 emails gratis al mes.
// el template json lo tenemos que poner a la par con la web por ejemplo user_name alli seria {{user_name}} y así

/// Ancho a partir del cual info y formulario van en dos columnas.
const double _twoColumnsMinWidth = 860;

class ContactTab extends StatefulWidget {
  const ContactTab({super.key});

  @override
  State<ContactTab> createState() => _ContactTabState();
}

class _ContactTabState extends State<ContactTab> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool twoColumns = constraints.maxWidth >= _twoColumnsMinWidth;
        return SingleChildScrollView(
          controller: _scrollController,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1040),
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, twoColumns ? 100 : 40, 24, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.contactText,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Dangrek',
                        fontSize: 40,
                      ),
                    ),
                    const SizedBox(height: 32),
                    if (twoColumns)
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 4, child: _ContactInfo()),
                          SizedBox(width: 56),
                          Expanded(flex: 6, child: _ContactForm()),
                        ],
                      )
                    else
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _ContactInfo(),
                          SizedBox(height: 40),
                          _ContactForm(),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Texto de introducción y botones a Telegram, X y email.
class _ContactInfo extends StatelessWidget {
  const _ContactInfo();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.contactText2,
          style: const TextStyle(
            color: Colors.grey,
            fontFamily: 'Questrial',
            fontSize: 18,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _ContactChip(
              text: 'Telegram',
              icon: FontAwesomeIcons.telegram,
              onTap: helper.telegram,
            ),
            _ContactChip(
              text: 'X',
              icon: FontAwesomeIcons.xTwitter,
              onTap: helper.twitter,
            ),
            _ContactChip(
              text: 'E-mail',
              icon: Icons.email_outlined,
              onTap: helper.mailTo,
            ),
          ],
        ),
      ],
    );
  }
}

/// Enlace de contacto en forma de píldora con borde.
class _ContactChip extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onTap;
  const _ContactChip({
    required this.text,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shape = StadiumBorder(
      side: BorderSide(color: theme.primaryColor.withAlpha(140)),
    );
    return Semantics(
      link: true,
      child: Material(
        color: theme.primaryColor.withAlpha(25),
        shape: shape,
        child: InkWell(
          customBorder: shape,
          hoverColor: theme.primaryColor.withAlpha(50),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 20, color: Colors.white),
                const SizedBox(width: 10),
                Text(
                  text,
                  style: TextStyle(
                    color: theme.linkColor,
                    fontFamily: 'Questrial',
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Formulario de contacto (EmailJS) dentro de una tarjeta.
class _ContactForm extends StatefulWidget {
  const _ContactForm();

  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  // Claves públicas de EmailJS: se pasan con --dart-define-from-file=emailjs.json
  static const String _serviceId = String.fromEnvironment(
    'EMAILJS_SERVICE_KEY',
  );
  static const String _templateId = String.fromEnvironment(
    'EMAILJS_TEMPLATE_KEY',
  );
  static const String _publicKey = String.fromEnvironment('EMAILJS_PUBLIC_KEY');

  static final RegExp _emailRegExp = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]{2,}$');

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _msgController = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _msgController.dispose();
    super.dispose();
  }

  void _showSnackBar(String text, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: error ? Colors.red.shade700 : null,
        content: Text(text, style: const TextStyle(color: Colors.white)),
      ),
    );
  }

  Future<void> _send() async {
    if (_sending) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (_serviceId.isEmpty || _templateId.isEmpty || _publicKey.isEmpty) {
      _showSnackBar(
        AppLocalizations.of(context)!.contactNotConfigured,
        error: true,
      );
      return;
    }

    setState(() => _sending = true);
    //values same than template in website -> see top
    final Map<String, dynamic> templateParams = {
      'user_name': _nameController.text.trim(),
      'user_email': _emailController.text.trim(),
      'message': _msgController.text.trim(),
    };
    try {
      await emailjs.send(
        _serviceId,
        _templateId,
        templateParams,
        const emailjs.Options(publicKey: _publicKey),
      );
      if (!mounted) return;
      _formKey.currentState?.reset();
      _nameController.clear();
      _emailController.clear();
      _msgController.clear();
      _showSnackBar(AppLocalizations.of(context)!.emailSended);
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(AppLocalizations.of(context)!.contactError, error: true);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final Color primary = Theme.of(context).primaryColor;
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: primary.withAlpha(20),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: primary.withAlpha(70)),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.contactAlternativeText,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'Dangrek',
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 24),
            _TextFieldCustom(
              hint: l10n.askName,
              label: l10n.nameText + l10n.symbolText,
              icon: Icons.person_outline,
              controller: _nameController,
              maxLength: 100,
              enabled: !_sending,
            ),
            _TextFieldCustom(
              hint: l10n.askEmail,
              label: l10n.emailText + l10n.symbolText,
              icon: Icons.mail_outline,
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              maxLength: 254,
              enabled: !_sending,
              extraValidator: (value) => _emailRegExp.hasMatch(value)
                  ? null
                  : l10n.contactInvalidEmail,
            ),
            _TextFieldCustom(
              hint: l10n.messageText,
              label: l10n.messageText + l10n.symbolText,
              icon: Icons.notes,
              controller: _msgController,
              multiline: true,
              maxLength: 2000,
              enabled: !_sending,
            ),
            _ButtonForm(sending: _sending, onPressed: _send),
          ],
        ),
      ),
    );
  }
}

class _ButtonForm extends StatelessWidget {
  final bool sending;
  final VoidCallback onPressed;
  const _ButtonForm({required this.sending, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: sending ? null : onPressed,
        child: sending
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(AppLocalizations.of(context)!.contactAction),
      ),
    );
  }
}

class _TextFieldCustom extends StatelessWidget {
  final String _text1, _text2;
  final IconData _icon;
  final bool _multiline;
  final TextEditingController controller;
  final int maxLength;
  final bool enabled;
  final TextInputType? keyboardType;
  final String? Function(String value)? extraValidator;
  final TextStyle _whiteTextStyle = const TextStyle(color: Colors.white);

  const _TextFieldCustom({
    required String hint,
    required String label,
    required IconData icon,
    required this.controller,
    required this.maxLength,
    this.enabled = true,
    bool multiline = false,
    this.keyboardType,
    this.extraValidator,
  }) : _text1 = hint,
       _text2 = label,
       _icon = icon,
       _multiline = multiline;

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    return Container(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: TextFormField(
        controller: controller,
        enabled: enabled,
        maxLength: maxLength,
        // El contador solo aparece cerca del límite.
        buildCounter:
            (
              context, {
              required currentLength,
              required isFocused,
              maxLength,
            }) => maxLength != null && currentLength > maxLength * 0.8
            ? Text(
                '$currentLength/$maxLength',
                style: const TextStyle(color: Colors.grey),
              )
            : null,
        textAlignVertical: TextAlignVertical.center,
        keyboardType:
            keyboardType ??
            (_multiline ? TextInputType.multiline : TextInputType.text),
        maxLines: _multiline ? 5 : 1,
        minLines: _multiline ? 5 : 1,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide(width: 1, color: primaryColor.withAlpha(90)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: primaryColor, width: 2.0),
            borderRadius: BorderRadius.circular(12.0),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red, width: 1.0),
            borderRadius: BorderRadius.circular(12.0),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red, width: 2.0),
            borderRadius: BorderRadius.circular(12.0),
          ),
          prefixIcon: _multiline
              ? Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Align(
                    alignment: Alignment.topCenter,
                    widthFactor: 1.0,
                    heightFactor: 5.0,
                    child: Icon(_icon, color: Colors.white70),
                  ),
                )
              : Icon(_icon, color: Colors.white70),
          hoverColor: primaryColor.withAlpha(50),
          hintText: _text1,
          hintStyle: const TextStyle(color: Colors.white38),
          labelText: _text2,
          labelStyle: const TextStyle(color: Colors.white70),
          alignLabelWithHint: true,
          filled: true,
          fillColor: Colors.black.withAlpha(60),
        ),
        style: _whiteTextStyle,
        validator: (value) {
          final text = value?.trim() ?? '';
          if (text.isEmpty) {
            return AppLocalizations.of(context)!.formEmptyField;
          }
          return extraValidator?.call(text);
        },
      ),
    );
  }
}
