import 'package:flutter/material.dart';
import 'package:curriculum_web/l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:emailjs/emailjs.dart' as emailjs;
import 'package:curriculum_web/utils/helpers.dart' as helper;
import 'package:curriculum_web/utils/breakpoints.dart';

//https://dashboard.emailjs.com/admin/templates/em0l598
// Para mandar los _emailForm se utiliza el servicio de emailjs con 200 emails gratis al mes.
// el template json lo tenemos que poner a la par con la web por ejemplo user_name alli seria {{user_name}} y así

class ContactTab extends StatefulWidget {
  const ContactTab({super.key});

  @override
  State<ContactTab> createState() => _ContactTabState();
}

class _ContactTabState extends State<ContactTab> {
  final GlobalKey _key = GlobalKey();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    final bool isScreenWide = isDesktopWidth(size.width);
    return LayoutBuilder(
      builder: (p0, p1) {
        return SingleChildScrollView(
          controller: _scrollController,
          child: Container(
            key: _key,
            margin: EdgeInsets.only(top: isScreenWide ? 150 : 50),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
              child: Flex(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                direction: isScreenWide ? Axis.horizontal : Axis.vertical,
                children: const [_AboutContentLeft(), _AboutContentRight()],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ContentBase extends StatelessWidget {
  final Widget _child;
  const _ContentBase(this._child);

  @override
  Widget build(BuildContext context) {
    final bool isScreenWide = isDesktop(context);
    return Container(
      padding: EdgeInsets.only(
        left: isScreenWide ? 50 : 0,
        right: isScreenWide ? 50 : 0,
        top: isScreenWide ? 0 : 50,
      ),
      width: MediaQuery.sizeOf(context).width / (isScreenWide ? 3 : 1),
      child: _child,
    );
  }
}

class _AboutContentLeft extends StatelessWidget {
  const _AboutContentLeft();

  @override
  Widget build(BuildContext context) {
    final bool isScreenWide = isDesktop(context);
    return _ContentBase(
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.contactText,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: 'Dangrek',
              fontSize: 32,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 25.0),
            child: Text(
              AppLocalizations.of(context)!.contactText2,
              style: const TextStyle(
                color: Colors.grey,
                fontFamily: 'Questrial',
                fontSize: 20,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: 8.0,
              top: 10,
              bottom: isScreenWide ? 50 : 0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 28,
              children: [
                _ContactType(
                  text: 'Telegram',
                  icon: FontAwesomeIcons.telegram,
                  actionClick: () => helper.telegram(),
                ),
                _ContactType(
                  text: 'X',
                  icon: FontAwesomeIcons.xTwitter,
                  actionClick: () => helper.twitter(),
                ),
                _ContactType(
                  text: 'E-mail',
                  icon: Icons.email,
                  actionClick: () => helper.mailTo(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactType extends StatelessWidget {
  final String text;
  final IconData icon;
  final void Function() actionClick;
  const _ContactType({
    required this.text,
    required this.icon,
    required this.actionClick,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => actionClick(),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: Icon(icon, size: 35, color: Colors.white),
          ),
          Text(
            text,
            style: TextStyle(
              decoration: TextDecoration.underline,
              color: Theme.of(context).primaryColor.withRed(250),
              fontFamily: 'Questrial',
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutContentRight extends StatefulWidget {
  const _AboutContentRight();

  @override
  State<_AboutContentRight> createState() => _AboutContentRightState();
}

class _AboutContentRightState extends State<_AboutContentRight> {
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
    return _ContentBase(
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.contactAlternativeText,
            textAlign: TextAlign.start,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: 'Dangrek',
              fontSize: 32,
            ),
          ),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 100.0),
                      child: _TextFieldCustom(
                        hint: l10n.askName,
                        label: l10n.nameText + l10n.symbolText,
                        icon: Icons.person,
                        controller: _nameController,
                        maxLength: 100,
                        enabled: !_sending,
                      ),
                    ),
                    Positioned(
                      right: 1,
                      top: 1,
                      child: Container(
                        alignment: Alignment.topRight,
                        child: Icon(
                          FontAwesomeIcons.arrowTurnDown,
                          size: 35,
                          color: Theme.of(context).primaryColor.withRed(200),
                        ),
                      ),
                    ),
                  ],
                ),
                _TextFieldCustom(
                  hint: l10n.askEmail,
                  label: l10n.emailText + l10n.symbolText,
                  icon: Icons.mail,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  maxLength: 254,
                  enabled: !_sending,
                  extraValidator: (value) => _emailRegExp.hasMatch(value)
                      ? null
                      : l10n.contactInvalidEmail,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _TextFieldCustom(
                      hint: l10n.messageText,
                      label: l10n.messageText + l10n.symbolText,
                      icon: Icons.text_fields,
                      controller: _msgController,
                      multiline: true,
                      maxLength: 2000,
                      enabled: !_sending,
                    ),
                    _ButtonForm(sending: _sending, onPressed: _send),
                  ],
                ),
              ],
            ),
          ),
        ],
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
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(
            Theme.of(context).primaryColor,
          ),
        ),
        onPressed: sending ? null : onPressed,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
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
      padding: const EdgeInsets.only(bottom: 35.0),
      constraints: const BoxConstraints(maxWidth: 600),
      child: TextFormField(
        controller: controller,
        enabled: enabled,
        maxLength: maxLength,
        textAlignVertical: TextAlignVertical.center,
        keyboardType:
            keyboardType ??
            (_multiline ? TextInputType.multiline : TextInputType.text),
        maxLines: _multiline ? 5 : 1,
        minLines: _multiline ? 5 : 1,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: const BorderSide(width: 1, color: Colors.white),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.white, width: 2.0),
            borderRadius: BorderRadius.circular(10.0),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red, width: 1.0),
            borderRadius: BorderRadius.circular(10.0),
          ),
          prefixIcon: _multiline
              ? Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Align(
                    alignment: Alignment.topCenter,
                    widthFactor: 1.0,
                    heightFactor: 5.0,
                    child: Icon(_icon, color: Colors.white),
                  ),
                )
              : Icon(_icon, color: Colors.white),
          hoverColor: primaryColor.withAlpha(50),
          hintText: _text1,
          hintStyle: _whiteTextStyle,
          labelText: _text2,
          labelStyle: _whiteTextStyle,
          alignLabelWithHint: true,
          filled: true,
          fillColor: primaryColor.withAlpha(35),
          counterStyle: const TextStyle(color: Colors.grey),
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
