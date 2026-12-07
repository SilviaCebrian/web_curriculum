// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:emailjs/emailjs.dart' as emailjs;
import 'package:curriculum_web/utils/helpers.dart' as helper;

//https://dashboard.emailjs.com/admin/templates/em0l598
// Para mandar los _emailForm se utiliza el servicio de emailjs con 200 emails gratis al mes.
// el template json lo tenemos que poner a la par con la web por ejemplo user_name alli seria {{user_name}} y así

class ContactTab extends StatefulWidget {
  const ContactTab({Key? key}) : super(key: key);

  @override
  State<ContactTab> createState() => _ContactTabState();
}

class _ContactTabState extends State<ContactTab> {
  final GlobalKey _key = GlobalKey();
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);
    final bool isScreenWide = size.width >= 1500;
    return LayoutBuilder(
      builder: (p0, p1) {
        return SingleChildScrollView(
          controller: _scrollController,
          child: Container(
              key: _key,
              margin: EdgeInsets.only(top: isScreenWide ? 150 : 50),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.05,
                ),
                child: Flex(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    direction: isScreenWide ? Axis.horizontal : Axis.vertical,
                    children: const [
                      _AboutContentLeft(),
                      _AboutContentRight()
                    ]),
              )),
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
    final bool isScreenWide = MediaQuery.sizeOf(context).width >= 1500;
    return Container(
      padding: EdgeInsets.only(left: 50, right: 50, top: isScreenWide ? 0 : 50),
      width: MediaQuery.sizeOf(context).width / (isScreenWide ? 3 : 1),
      child: _child,
    );
  }
}

class _AboutContentLeft extends StatelessWidget {
  const _AboutContentLeft();

  @override
  Widget build(BuildContext context) {
    final bool isScreenWide = MediaQuery.sizeOf(context).width >= 1500;
    return _ContentBase(Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.contactText,
          style: const TextStyle(
              color: Colors.white, fontFamily: 'Dangrek', fontSize: 32),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 25.0),
          child: Text(
            AppLocalizations.of(context)!.contactText2,
            style: const TextStyle(
                color: Colors.grey, fontFamily: 'Questrial', fontSize: 20),
          ),
        ),
        SizedBox(
          height: MediaQuery.of(context).size.height / 2,
          child: Padding(
            padding: EdgeInsets.only(left: 8.0, bottom: isScreenWide ? 50 : 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _ContactType(
                    text: 'Telegram',
                    icon: FontAwesomeIcons.telegram,
                    actionClick: () => helper.telegram()),
                _ContactType(
                    text: 'X',
                    icon: FontAwesomeIcons.xTwitter,
                    actionClick: () => helper.twitter()),
                _ContactType(
                    text: 'E-mail',
                    icon: Icons.email,
                    actionClick: () => helper.mailTo()),
              ],
            ),
          ),
        ),
      ],
    ));
  }
}

class _ContactType extends StatelessWidget {
  final String text;
  final IconData icon;
  final void Function() actionClick;
  const _ContactType(
      {required this.text, required this.icon, required this.actionClick});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () => actionClick(),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 15.0),
              child: Icon(
                icon,
                size: 35,
                color: Colors.white,
              ),
            ),
            Text(
              text,
              style: TextStyle(
                  decoration: TextDecoration.underline,
                  color: Theme.of(context).primaryColor.withRed(250),
                  fontFamily: 'Questrial',
                  fontSize: 18),
            ),
          ],
        ));
  }
}

class _AboutContentRight extends StatefulWidget {
  const _AboutContentRight();

  @override
  State<_AboutContentRight> createState() => _AboutContentRightState();
}

class _AboutContentRightState extends State<_AboutContentRight> {
  late String _nameForm, _emailForm, _msgForm;

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return _ContentBase(
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(AppLocalizations.of(context)!.contactAlternativeText,
              textAlign: TextAlign.start,
              style: const TextStyle(
                  color: Colors.white, fontFamily: 'Dangrek', fontSize: 32)),
          Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 100.0),
                      child: _TextFieldCustom(
                          AppLocalizations.of(context)!.askName,
                          AppLocalizations.of(context)!.nameText +
                              AppLocalizations.of(context)!.symbolText,
                          Icons.person,
                          false,
                          ((p0) => _nameForm = p0!)),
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
                  AppLocalizations.of(context)!.askEmail,
                  AppLocalizations.of(context)!.emailText +
                      AppLocalizations.of(context)!.symbolText,
                  Icons.mail,
                  false,
                  ((p0) => _emailForm = p0!),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _TextFieldCustom(
                        AppLocalizations.of(context)!.messageText,
                        AppLocalizations.of(context)!.messageText +
                            AppLocalizations.of(context)!.symbolText,
                        Icons.text_fields,
                        true,
                        ((p0) => _msgForm = p0!)),
                    _ButtonForm(formKey, _nameForm, _emailForm, _msgForm)
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _ButtonForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final String nameForm, emailForm, msgForm;
  const _ButtonForm(this.formKey, this.nameForm, this.emailForm, this.msgForm);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ElevatedButton(
        style: ButtonStyle(
            backgroundColor:
                MaterialStatePropertyAll(Theme.of(context).primaryColor)),
        onPressed: () async {
          if (formKey.currentState!.validate()) {
            formKey.currentState?.save();
            //values same than template in website -> see top
            Map<String, dynamic> templateParams = {
              'user_name': nameForm,
              'user_email': emailForm,
              'message': msgForm
            };
            try {
              await emailjs
                  .send(
                    dotenv.get('EMAILJS_SERVICE_KEY'),
                    dotenv.get('EMAILJS_TEMPLATE_KEY'),
                    templateParams,
                    emailjs.Options(
                      publicKey: dotenv.get('EMAILJS_PUBLIC_KEY'),
                      privateKey: dotenv.get('EMAILJS_PRIVATE_KEY'),
                    ),
                  )
                  .then((value) => ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text(
                          AppLocalizations.of(context)!.emailSended,
                          style: const TextStyle(color: Colors.white),
                        )),
                      ));
              // print('Email sended.');
            } catch (error) {
              print(error.toString());
            }
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(AppLocalizations.of(context)!.contactAction),
        ),
      ),
    );
  }
}

class _TextFieldCustom extends StatelessWidget {
  final String _text1, _text2;
  final IconData _icon;
  final bool _multiline;
  final void Function(String?) _onSave;
  final TextStyle _whiteTextStyle = const TextStyle(color: Colors.white);

  const _TextFieldCustom(
      this._text1, this._text2, this._icon, this._multiline, this._onSave);

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    return Container(
      padding: const EdgeInsets.only(bottom: 35.0),
      width: 600,
      child: TextFormField(
        textAlignVertical: TextAlignVertical.center,
        keyboardType: _multiline ? TextInputType.multiline : TextInputType.text,
        maxLines: _multiline ? 5 : 1,
        minLines: _multiline ? 5 : 1,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: const BorderSide(width: 1, color: Colors.white)),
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
                    child: Icon(
                      _icon,
                      color: Colors.white,
                    ),
                  ))
              : Icon(
                  _icon,
                  color: Colors.white,
                ),
          hoverColor: primaryColor.withAlpha(50),
          hintText: _text1,
          hintStyle: _whiteTextStyle,
          labelText: _text2,
          labelStyle: _whiteTextStyle,
          alignLabelWithHint: true,
          filled: true,
          fillColor: primaryColor.withAlpha(35),
        ),
        style: _whiteTextStyle,
        onSaved: _onSave,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return AppLocalizations.of(context)!.formEmptyField;
          }
          return null;
        },
      ),
    );
  }
}
