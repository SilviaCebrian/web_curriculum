import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @tooltipLinkedin.
  ///
  /// In es, this message translates to:
  /// **'Abrir LinkedIn'**
  String get tooltipLinkedin;

  /// No description provided for @tooltipGithub.
  ///
  /// In es, this message translates to:
  /// **'Abrir GitHub'**
  String get tooltipGithub;

  /// No description provided for @tooltipMenu.
  ///
  /// In es, this message translates to:
  /// **'Menú'**
  String get tooltipMenu;

  /// No description provided for @tooltipEmail.
  ///
  /// In es, this message translates to:
  /// **'Enviar email'**
  String get tooltipEmail;

  /// No description provided for @tooltipScrollLeft.
  ///
  /// In es, this message translates to:
  /// **'Anterior'**
  String get tooltipScrollLeft;

  /// No description provided for @tooltipScrollRight.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get tooltipScrollRight;

  /// No description provided for @scrollToBottom.
  ///
  /// In es, this message translates to:
  /// **'Ir al final'**
  String get scrollToBottom;

  /// No description provided for @scrollToTop.
  ///
  /// In es, this message translates to:
  /// **'Volver arriba'**
  String get scrollToTop;

  /// No description provided for @webTitle.
  ///
  /// In es, this message translates to:
  /// **'Silvia Cebrián Ruiz'**
  String get webTitle;

  /// No description provided for @headerTitle.
  ///
  /// In es, this message translates to:
  /// **'Silvia FS Developer'**
  String get headerTitle;

  /// No description provided for @email.
  ///
  /// In es, this message translates to:
  /// **'SilviaCebrianRuiz@gmail'**
  String get email;

  /// No description provided for @home.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get home;

  /// No description provided for @aboutMe.
  ///
  /// In es, this message translates to:
  /// **'Sobre mi'**
  String get aboutMe;

  /// No description provided for @projects.
  ///
  /// In es, this message translates to:
  /// **'Proyectos'**
  String get projects;

  /// No description provided for @contact.
  ///
  /// In es, this message translates to:
  /// **'Contacto'**
  String get contact;

  /// No description provided for @knowledgeText.
  ///
  /// In es, this message translates to:
  /// **'Conocimientos en:'**
  String get knowledgeText;

  /// No description provided for @knowledge_1.
  ///
  /// In es, this message translates to:
  /// **'· Flutter'**
  String get knowledge_1;

  /// No description provided for @knowledge_2.
  ///
  /// In es, this message translates to:
  /// **'· Inteligencia Artificial'**
  String get knowledge_2;

  /// No description provided for @knowledge_3.
  ///
  /// In es, this message translates to:
  /// **'· Android nativo (Kotlin)'**
  String get knowledge_3;

  /// No description provided for @knowledge_4.
  ///
  /// In es, this message translates to:
  /// **'· E-learning (SCORM/LTI)'**
  String get knowledge_4;

  /// No description provided for @knowledge_5.
  ///
  /// In es, this message translates to:
  /// **'· Unity'**
  String get knowledge_5;

  /// No description provided for @knowledge_6.
  ///
  /// In es, this message translates to:
  /// **'· Solidity'**
  String get knowledge_6;

  /// No description provided for @knowledge_7.
  ///
  /// In es, this message translates to:
  /// **'· Realidad Aumentada'**
  String get knowledge_7;

  /// No description provided for @knowledge_8.
  ///
  /// In es, this message translates to:
  /// **'· Bots'**
  String get knowledge_8;

  /// No description provided for @homeTabTitle.
  ///
  /// In es, this message translates to:
  /// **'Desarrolladora Senior Flutter'**
  String get homeTabTitle;

  /// No description provided for @homeTabSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Apps móviles y web, de la idea a producción.\nIA, backend y e-learning.'**
  String get homeTabSubtitle;

  /// No description provided for @yearsWorkingMultiText1.
  ///
  /// In es, this message translates to:
  /// **'Años\nTrabajando\nEn múltiples tecnologías'**
  String get yearsWorkingMultiText1;

  /// No description provided for @yearsWorkingMultiText2.
  ///
  /// In es, this message translates to:
  /// **'Años\nTrabajando\nEn múltiples tecnologías'**
  String get yearsWorkingMultiText2;

  /// No description provided for @experienceTitle.
  ///
  /// In es, this message translates to:
  /// **'Experiencia'**
  String get experienceTitle;

  /// No description provided for @experienceSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Desde 2018 desarrollando apps, juegos y webs. Desde 2023, única desarrolladora en Inmertech.'**
  String get experienceSubtitle;

  /// No description provided for @experienceEntry4Title.
  ///
  /// In es, this message translates to:
  /// **'· Inmertech  »  2023 - Actualidad'**
  String get experienceEntry4Title;

  /// No description provided for @experienceEntry4Example1.
  ///
  /// In es, this message translates to:
  /// **'Portal, simuladores y módulo de IA'**
  String get experienceEntry4Example1;

  /// No description provided for @experienceEntry4Example2.
  ///
  /// In es, this message translates to:
  /// **'Integración con Moodle (SCORM/LTI)'**
  String get experienceEntry4Example2;

  /// No description provided for @experienceEntry1Title.
  ///
  /// In es, this message translates to:
  /// **'· En Unity  »  Desde 2018 - 2023'**
  String get experienceEntry1Title;

  /// No description provided for @experienceEntry1Example1.
  ///
  /// In es, this message translates to:
  /// **'Juegos 2D/3D con juguetes reales'**
  String get experienceEntry1Example1;

  /// No description provided for @experienceEntry1Example2.
  ///
  /// In es, this message translates to:
  /// **'Apps con Realidad Aumentada e Inteligencia Artificial'**
  String get experienceEntry1Example2;

  /// No description provided for @experienceEntry2Title.
  ///
  /// In es, this message translates to:
  /// **'· En Flutter  »  Desde 2020 - Actualidad'**
  String get experienceEntry2Title;

  /// No description provided for @experienceEntry2Example1.
  ///
  /// In es, this message translates to:
  /// **'Apps móviles y webs'**
  String get experienceEntry2Example1;

  /// No description provided for @experienceEntry2Example2.
  ///
  /// In es, this message translates to:
  /// **'Liflow: app propia para TDAH (en desarrollo)'**
  String get experienceEntry2Example2;

  /// No description provided for @experienceEntry3Title.
  ///
  /// In es, this message translates to:
  /// **'· En Solidity  »  Desde 2021 - 2022'**
  String get experienceEntry3Title;

  /// No description provided for @experienceEntry3Example1.
  ///
  /// In es, this message translates to:
  /// **'Proyecto propio con Smart Contracts de juego NFT'**
  String get experienceEntry3Example1;

  /// No description provided for @otherKnowledge1Title.
  ///
  /// In es, this message translates to:
  /// **'Idiomas'**
  String get otherKnowledge1Title;

  /// No description provided for @otherKnowledge1Description.
  ///
  /// In es, this message translates to:
  /// **'Español y valenciano nativos e inglés básico.'**
  String get otherKnowledge1Description;

  /// No description provided for @otherKnowledge2Title.
  ///
  /// In es, this message translates to:
  /// **'Lenguajes'**
  String get otherKnowledge2Title;

  /// No description provided for @otherKnowledge2Description.
  ///
  /// In es, this message translates to:
  /// **'Dart, Kotlin, C#, Solidity y JavaScript.'**
  String get otherKnowledge2Description;

  /// No description provided for @otherKnowledge3Title.
  ///
  /// In es, this message translates to:
  /// **'Android nativo'**
  String get otherKnowledge3Title;

  /// No description provided for @otherKnowledge3Description.
  ///
  /// In es, this message translates to:
  /// **'Kotlin, alarmas y servicios nativos.'**
  String get otherKnowledge3Description;

  /// No description provided for @otherKnowledge4Title.
  ///
  /// In es, this message translates to:
  /// **'Bases de Datos'**
  String get otherKnowledge4Title;

  /// No description provided for @otherKnowledge4Description.
  ///
  /// In es, this message translates to:
  /// **'Firebase, Hive, SQLite y MySQL.'**
  String get otherKnowledge4Description;

  /// No description provided for @otherKnowledge5Title.
  ///
  /// In es, this message translates to:
  /// **'Web'**
  String get otherKnowledge5Title;

  /// No description provided for @otherKnowledge5Description.
  ///
  /// In es, this message translates to:
  /// **'Cloudflare Workers, SEO, WordPress y hosting.'**
  String get otherKnowledge5Description;

  /// No description provided for @otherKnowledge6Title.
  ///
  /// In es, this message translates to:
  /// **'Realidad Aumentada'**
  String get otherKnowledge6Title;

  /// No description provided for @otherKnowledge6Description.
  ///
  /// In es, this message translates to:
  /// **'Vuforia AR, AR Core y AR Kit.'**
  String get otherKnowledge6Description;

  /// No description provided for @otherKnowledge7Title.
  ///
  /// In es, this message translates to:
  /// **'Inteligencia Artificial'**
  String get otherKnowledge7Title;

  /// No description provided for @otherKnowledge7Description.
  ///
  /// In es, this message translates to:
  /// **'OpenAI (asistentes y chat), Claude, Gemini, Wit AI y Google AI.'**
  String get otherKnowledge7Description;

  /// No description provided for @otherKnowledge8Title.
  ///
  /// In es, this message translates to:
  /// **'Blockchain'**
  String get otherKnowledge8Title;

  /// No description provided for @otherKnowledge8Description.
  ///
  /// In es, this message translates to:
  /// **'Smart Contracts y trading.'**
  String get otherKnowledge8Description;

  /// No description provided for @otherKnowledge9Title.
  ///
  /// In es, this message translates to:
  /// **'Diseño'**
  String get otherKnowledge9Title;

  /// No description provided for @otherKnowledge9Description.
  ///
  /// In es, this message translates to:
  /// **'Photoshop, Illustrator, edición música y vídeos.'**
  String get otherKnowledge9Description;

  /// No description provided for @otherKnowledge10Title.
  ///
  /// In es, this message translates to:
  /// **'Bots'**
  String get otherKnowledge10Title;

  /// No description provided for @otherKnowledge10Description.
  ///
  /// In es, this message translates to:
  /// **'Para Discord, blockchain e interacción con APIs.'**
  String get otherKnowledge10Description;

  /// No description provided for @otherKnowledge11Title.
  ///
  /// In es, this message translates to:
  /// **'Control de versiones'**
  String get otherKnowledge11Title;

  /// No description provided for @otherKnowledge11Description.
  ///
  /// In es, this message translates to:
  /// **'Git (GitHub, GitLab).'**
  String get otherKnowledge11Description;

  /// No description provided for @otherKnowledge12Title.
  ///
  /// In es, this message translates to:
  /// **'UI & UX'**
  String get otherKnowledge12Title;

  /// No description provided for @otherKnowledge12Description.
  ///
  /// In es, this message translates to:
  /// **'Diseños propios o de Figma.'**
  String get otherKnowledge12Description;

  /// No description provided for @otherKnowledge13Title.
  ///
  /// In es, this message translates to:
  /// **'Arquitectura'**
  String get otherKnowledge13Title;

  /// No description provided for @otherKnowledge13Description.
  ///
  /// In es, this message translates to:
  /// **'Clean Architecture, MVVM y Riverpod.'**
  String get otherKnowledge13Description;

  /// No description provided for @otherKnowledge14Title.
  ///
  /// In es, this message translates to:
  /// **'E-learning'**
  String get otherKnowledge14Title;

  /// No description provided for @otherKnowledge14Description.
  ///
  /// In es, this message translates to:
  /// **'Moodle, SCORM y LTI.'**
  String get otherKnowledge14Description;

  /// No description provided for @otherKnowledge15Title.
  ///
  /// In es, this message translates to:
  /// **'Firebase'**
  String get otherKnowledge15Title;

  /// No description provided for @otherKnowledge15Description.
  ///
  /// In es, this message translates to:
  /// **'Auth, notificaciones, almacenamiento, distribución.'**
  String get otherKnowledge15Description;

  /// No description provided for @tecnologiesText.
  ///
  /// In es, this message translates to:
  /// **'· Tecnologías:'**
  String get tecnologiesText;

  /// No description provided for @linksText.
  ///
  /// In es, this message translates to:
  /// **'· Enlaces:'**
  String get linksText;

  /// No description provided for @flutterName.
  ///
  /// In es, this message translates to:
  /// **'· FLUTTER:'**
  String get flutterName;

  /// No description provided for @flutterContent1Title.
  ///
  /// In es, this message translates to:
  /// **'· Aplicación Lista de la compra 2020'**
  String get flutterContent1Title;

  /// No description provided for @flutterContent1Subtitle.
  ///
  /// In es, this message translates to:
  /// **'App creada para aprender los conceptos básicos de flutter. En ella, se usan providers, blocs, APIs, creación de cuentas ... Además sirvió para aprender el funcionamiento de la Play Store y el SEO en las aplicaciones.'**
  String get flutterContent1Subtitle;

  /// No description provided for @flutterContent1UrlText1.
  ///
  /// In es, this message translates to:
  /// **'Listonology - PlayStore'**
  String get flutterContent1UrlText1;

  /// No description provided for @flutterContent1Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'Firebase - Facebook - X - Google Auth, Cloud Firestore, Firebase notifications, Admob, SQlite.'**
  String get flutterContent1Tecnologies;

  /// No description provided for @flutterContent1Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Lista:'**
  String get flutterContent1Image1Title;

  /// No description provided for @flutterContent1Image1Description.
  ///
  /// In es, this message translates to:
  /// **'Listado simple con colores e iconos para diferenciar fácilmente los productos para una compra más intuitiva y rápida.'**
  String get flutterContent1Image1Description;

  /// No description provided for @flutterContent1Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Categorías:'**
  String get flutterContent1Image2Title;

  /// No description provided for @flutterContent1Image2Description.
  ///
  /// In es, this message translates to:
  /// **'Dispone de categorías predefinidas con las que ahorrar tiempo al usuario, además de permitir crear productos nuevos.'**
  String get flutterContent1Image2Description;

  /// No description provided for @flutterContent1Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Compartir:'**
  String get flutterContent1Image3Title;

  /// No description provided for @flutterContent1Image3Description.
  ///
  /// In es, this message translates to:
  /// **'Dispone de un sistema con el que compartir la lista con otras personas que también dispongan de la aplicación.'**
  String get flutterContent1Image3Description;

  /// No description provided for @flutterContent2Title.
  ///
  /// In es, this message translates to:
  /// **'· Plataforma Aiju 2020 - 2023'**
  String get flutterContent2Title;

  /// No description provided for @flutterContent2Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Web que permite integrar varias inteligencias artificiales con aplicaciones de los usuarios de la plataforma. Este proyecto está mucho más elaborado y en él si se usan providers, apis y sistema de inicio de sesión.'**
  String get flutterContent2Subtitle;

  /// No description provided for @flutterContent2UrlText1.
  ///
  /// In es, this message translates to:
  /// **'Presentación del proyecto 2020'**
  String get flutterContent2UrlText1;

  /// No description provided for @flutterContent2UrlText2.
  ///
  /// In es, this message translates to:
  /// **'Presentación del proyecto 2021'**
  String get flutterContent2UrlText2;

  /// No description provided for @flutterContent2UrlText3.
  ///
  /// In es, this message translates to:
  /// **'Presentación del proyecto 2022-2023'**
  String get flutterContent2UrlText3;

  /// No description provided for @flutterContent2Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'Wit.ai, Google AI, Clarifai AI, Firebase.'**
  String get flutterContent2Tecnologies;

  /// No description provided for @flutterContent2Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Inicio de sesión:'**
  String get flutterContent2Image1Title;

  /// No description provided for @flutterContent2Image1Description.
  ///
  /// In es, this message translates to:
  /// **'Se usan los servicios de firebase auth y firebase database para obtener la información de inicio de sesion y del usuario.'**
  String get flutterContent2Image1Description;

  /// No description provided for @flutterContent2Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Menú inicial:'**
  String get flutterContent2Image2Title;

  /// No description provided for @flutterContent2Image2Description.
  ///
  /// In es, this message translates to:
  /// **'El usuario puede elegir entre usar la inteligencia artificial, visualizar los datos obtenidos en varias aplicaciones u obtener información de los juguetes.'**
  String get flutterContent2Image2Description;

  /// No description provided for @flutterContent2Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Menú IAs:'**
  String get flutterContent2Image3Title;

  /// No description provided for @flutterContent2Image3Description.
  ///
  /// In es, this message translates to:
  /// **'Con cuatro IAs con las que interaccionar. El usuario registra su aplicación y puede usarlas en sus proyectos.'**
  String get flutterContent2Image3Description;

  /// No description provided for @flutterContent2Image4Title.
  ///
  /// In es, this message translates to:
  /// **'Chatbot:'**
  String get flutterContent2Image4Title;

  /// No description provided for @flutterContent2Image4Description.
  ///
  /// In es, this message translates to:
  /// **'Permite entrenar a la IA utilizando expresiones e intenciones. Por ejemplo podemos registrar acciones como salir, ir o poner y utilizarlas en una aplicación.'**
  String get flutterContent2Image4Description;

  /// No description provided for @flutterContent2Image5Title.
  ///
  /// In es, this message translates to:
  /// **'Interpretación de imágenes:'**
  String get flutterContent2Image5Title;

  /// No description provided for @flutterContent2Image5Description.
  ///
  /// In es, this message translates to:
  /// **'Permite entrenar a la IA con imágenes personalizadas, por ejemplo que diferencie entre perros y gatos o entre distintos tipos de puzzles.'**
  String get flutterContent2Image5Description;

  /// No description provided for @flutterContent2Image6Title.
  ///
  /// In es, this message translates to:
  /// **'Reconocimiento de sentimientos:'**
  String get flutterContent2Image6Title;

  /// No description provided for @flutterContent2Image6Description.
  ///
  /// In es, this message translates to:
  /// **'La IA interpreta mediante una frase o una palabra si el usuario transmite un sentimiento positivo/negativo o neutral.'**
  String get flutterContent2Image6Description;

  /// No description provided for @flutterContent2Image7Title.
  ///
  /// In es, this message translates to:
  /// **'Reconocimiento de imágenes:'**
  String get flutterContent2Image7Title;

  /// No description provided for @flutterContent2Image7Description.
  ///
  /// In es, this message translates to:
  /// **'La IA reconoce distintas entidades en una foto y es capaz de etiquetarlas con una gran precisión.'**
  String get flutterContent2Image7Description;

  /// No description provided for @flutterContent2Image8Title.
  ///
  /// In es, this message translates to:
  /// **'Datos por aplicación:'**
  String get flutterContent2Image8Title;

  /// No description provided for @flutterContent2Image8Description.
  ///
  /// In es, this message translates to:
  /// **'Los usuarios registran sus aplicaciones en la plataforma y pueden visualizar los datos obtenidos a través de la App.'**
  String get flutterContent2Image8Description;

  /// No description provided for @flutterContent2Image9Title.
  ///
  /// In es, this message translates to:
  /// **'Estructura del proyecto:'**
  String get flutterContent2Image9Title;

  /// No description provided for @flutterContent2Image9Description.
  ///
  /// In es, this message translates to:
  /// **'Un vistazo rápido a la estructura, este proyecto cuenta con widgets propios, providers e interacción con varias APIs. Todo el proyecto ha sido diseñado y hecho por mi.'**
  String get flutterContent2Image9Description;

  /// No description provided for @flutterContent3Title.
  ///
  /// In es, this message translates to:
  /// **'· Web curriculum 2023'**
  String get flutterContent3Title;

  /// No description provided for @flutterContent3Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Web creada para mostrar mi trabajo de una forma más visual utilizando el SDK de Flutter. En ella, aplico los conocimientos adquiridos durante estos años en técnicas de diseño y traducciones.'**
  String get flutterContent3Subtitle;

  /// No description provided for @flutterContent3Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Inicio:'**
  String get flutterContent3Image1Title;

  /// No description provided for @flutterContent3Image1Description.
  ///
  /// In es, this message translates to:
  /// **'Portada simple con la que dar un vistazo rápido a las tecnologías con las que he estado trabajado.'**
  String get flutterContent3Image1Description;

  /// No description provided for @flutterContent3Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Sobre mí:'**
  String get flutterContent3Image2Title;

  /// No description provided for @flutterContent3Image2Description.
  ///
  /// In es, this message translates to:
  /// **'Información de mi trayectoria profesional y de los conocimientos adquiridos sobre los distintos campos/tecnologías.'**
  String get flutterContent3Image2Description;

  /// No description provided for @flutterContent3Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Proyectos:'**
  String get flutterContent3Image3Title;

  /// No description provided for @flutterContent3Image3Description.
  ///
  /// In es, this message translates to:
  /// **'Listado resumen de mis aplicaciones dónde se especifican las tecnologías usadas, enlaces de interés y fotos de los proyectos.'**
  String get flutterContent3Image3Description;

  /// No description provided for @flutterContent4Title.
  ///
  /// In es, this message translates to:
  /// **'· Petit App Versión 1.0 2023'**
  String get flutterContent4Title;

  /// No description provided for @flutterContent4Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Reestructuración y puesta a punto de una aplicación de red social con colaboración de otro desarrollador. La aplicación se había hecho en FlutterFlow, por lo que se refactorizó y crearon widgets reutilizables, mejoró el backend y se implementó/mejoró las funcionalidades de login, usuarios, bloqueo de contenido/usuario, chats, eventos, perfil... Asi como, la implementación del diseño del 80% de la interfaz ya diseñada en figma.'**
  String get flutterContent4Subtitle;

  /// No description provided for @flutterContent4Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'Firebase Auth, Firebase Storage, Google/IOS Auth, APIs, Figma.'**
  String get flutterContent4Tecnologies;

  /// No description provided for @flutterContent4Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Creación cuentas:'**
  String get flutterContent4Image1Title;

  /// No description provided for @flutterContent4Image1Description.
  ///
  /// In es, this message translates to:
  /// **'El usuario puede crearse una cuenta en la plataforma usando email y contraseña o usando la autenticación de Google/Apple.'**
  String get flutterContent4Image1Description;

  /// No description provided for @flutterContent4Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Pincode:'**
  String get flutterContent4Image2Title;

  /// No description provided for @flutterContent4Image2Description.
  ///
  /// In es, this message translates to:
  /// **'Sistema de verificación que se envía el email del usuario al registrarse.'**
  String get flutterContent4Image2Description;

  /// No description provided for @flutterContent4Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Inicio de Sesión:'**
  String get flutterContent4Image3Title;

  /// No description provided for @flutterContent4Image3Description.
  ///
  /// In es, this message translates to:
  /// **'Sistema de inicio de sesión por los mismos métodos citados anteriormente.'**
  String get flutterContent4Image3Description;

  /// No description provided for @flutterContent4Image4Title.
  ///
  /// In es, this message translates to:
  /// **'Evento:'**
  String get flutterContent4Image4Title;

  /// No description provided for @flutterContent4Image4Description.
  ///
  /// In es, this message translates to:
  /// **'Permite la visualización del evento activo en la aplicación. El usuario puede unirse al evento, votar los posts que más le gusten y ver la clasificación.'**
  String get flutterContent4Image4Description;

  /// No description provided for @flutterContent4Image5Title.
  ///
  /// In es, this message translates to:
  /// **'Ranking:'**
  String get flutterContent4Image5Title;

  /// No description provided for @flutterContent4Image5Description.
  ///
  /// In es, this message translates to:
  /// **'Creación del sistema de ranking en tiempo real donde el usuario puede ver el estado del evento y de su posición, si es que participa.'**
  String get flutterContent4Image5Description;

  /// No description provided for @flutterContent4Image6Title.
  ///
  /// In es, this message translates to:
  /// **'Sistema de votos:'**
  String get flutterContent4Image6Title;

  /// No description provided for @flutterContent4Image6Description.
  ///
  /// In es, this message translates to:
  /// **'El usuario puede interactuar con los posts que participan en el evento y votar los que más le gusten, hasta un máximo de 3 votos.'**
  String get flutterContent4Image6Description;

  /// No description provided for @flutterContent4Image7Title.
  ///
  /// In es, this message translates to:
  /// **'Chat global:'**
  String get flutterContent4Image7Title;

  /// No description provided for @flutterContent4Image7Description.
  ///
  /// In es, this message translates to:
  /// **'Sistema de chat que permite visualizar conversaciones con otra persona o grupos, con un buscador integrado. El chat venía semi hecho, aunque se han implementado mejoras y funcionalidades.'**
  String get flutterContent4Image7Description;

  /// No description provided for @flutterContent4Image8Title.
  ///
  /// In es, this message translates to:
  /// **'Chat grupo:'**
  String get flutterContent4Image8Title;

  /// No description provided for @flutterContent4Image8Description.
  ///
  /// In es, this message translates to:
  /// **'Grupo de chat entre varias personas que permite además de hablar, enviar imágenes, añadir usuarios o visualizar los componentes.'**
  String get flutterContent4Image8Description;

  /// No description provided for @flutterContent4Image9Title.
  ///
  /// In es, this message translates to:
  /// **'Chat individual:'**
  String get flutterContent4Image9Title;

  /// No description provided for @flutterContent4Image9Description.
  ///
  /// In es, this message translates to:
  /// **'Chat individual entre dos personas de la aplicación, solamente pueden hablar los usuarios que sean amigos entre sí.'**
  String get flutterContent4Image9Description;

  /// No description provided for @flutterContent4Image10Title.
  ///
  /// In es, this message translates to:
  /// **'Perfil:'**
  String get flutterContent4Image10Title;

  /// No description provided for @flutterContent4Image10Description.
  ///
  /// In es, this message translates to:
  /// **'Perfil del usuario que muestra la información asociada a este, asi como los posts que ha publicado. Puede ver el detalle de todos y editarlos en el caso de que sea su propio perfil.'**
  String get flutterContent4Image10Description;

  /// No description provided for @flutterContent4Image11Title.
  ///
  /// In es, this message translates to:
  /// **'Editar perfil:'**
  String get flutterContent4Image11Title;

  /// No description provided for @flutterContent4Image11Description.
  ///
  /// In es, this message translates to:
  /// **'El usuario puede editar su foto, nombre o biografía en esta sección accediendo a widgets personalizados creados según figma.'**
  String get flutterContent4Image11Description;

  /// No description provided for @flutterContent4Image12Title.
  ///
  /// In es, this message translates to:
  /// **'Opciones perfil:'**
  String get flutterContent4Image12Title;

  /// No description provided for @flutterContent4Image12Description.
  ///
  /// In es, this message translates to:
  /// **'Opciones típicas de un perfil, en este apartado el usuario puede desactivar notificaciones, borrar la cuenta, cerrar sesión, enviar un ticket...'**
  String get flutterContent4Image12Description;

  /// No description provided for @flutterContent5Title.
  ///
  /// In es, this message translates to:
  /// **'· Plataforma Inmertech 2023 - Actualidad'**
  String get flutterContent5Title;

  /// No description provided for @flutterContent5Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Plataforma web de serious games para formación corporativa, en la que soy la única desarrolladora desde 2023 (más de 1.500 commits). Reúne el portal de gestión y los juegos, que se definen por JSON para crear nuevos sin tocar código. Integrada con Moodle (SCORM/LTI), con Cloud Functions, reglas de seguridad de Firestore, Sentry y tests automáticos.'**
  String get flutterContent5Subtitle;

  /// No description provided for @flutterContent5Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'Firebase, GetX, Riverpod, OpenAI, Cloudflare Workers, SCORM/LTI, Sentry.'**
  String get flutterContent5Tecnologies;

  /// No description provided for @flutterContent5Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Login:'**
  String get flutterContent5Image1Title;

  /// No description provided for @flutterContent5Image1Description.
  ///
  /// In es, this message translates to:
  /// **'Acceso con Firebase Auth; los usuarios los da de alta alguien con permisos.'**
  String get flutterContent5Image1Description;

  /// No description provided for @flutterContent5Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Portal:'**
  String get flutterContent5Image2Title;

  /// No description provided for @flutterContent5Image2Description.
  ///
  /// In es, this message translates to:
  /// **'Secciones según el rol: juegos, usuarios, licencias, demos y soporte.'**
  String get flutterContent5Image2Description;

  /// No description provided for @flutterContent5Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Detalle del juego:'**
  String get flutterContent5Image3Title;

  /// No description provided for @flutterContent5Image3Description.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas e información de cada partida para el gestor.'**
  String get flutterContent5Image3Description;

  /// No description provided for @flutterContent5Image4Title.
  ///
  /// In es, this message translates to:
  /// **'Informe:'**
  String get flutterContent5Image4Title;

  /// No description provided for @flutterContent5Image4Description.
  ///
  /// In es, this message translates to:
  /// **'Las estadísticas clave de la partida, exportables a PDF y Excel.'**
  String get flutterContent5Image4Description;

  /// No description provided for @flutterContent5Image5Title.
  ///
  /// In es, this message translates to:
  /// **'Simuladores:'**
  String get flutterContent5Image5Title;

  /// No description provided for @flutterContent5Image5Description.
  ///
  /// In es, this message translates to:
  /// **'Novelas visuales que evalúan aptitudes con decisiones en distintos escenarios.'**
  String get flutterContent5Image5Description;

  /// No description provided for @flutterContent5Image6Title.
  ///
  /// In es, this message translates to:
  /// **'Novela visual:'**
  String get flutterContent5Image6Title;

  /// No description provided for @flutterContent5Image6Description.
  ///
  /// In es, this message translates to:
  /// **'Personajes que hablan y simulan reuniones o conversaciones.'**
  String get flutterContent5Image6Description;

  /// No description provided for @flutterContent5Image7Title.
  ///
  /// In es, this message translates to:
  /// **'Decisiones:'**
  String get flutterContent5Image7Title;

  /// No description provided for @flutterContent5Image7Description.
  ///
  /// In es, this message translates to:
  /// **'Cada decisión se guarda y se puntúa para evaluar al jugador.'**
  String get flutterContent5Image7Description;

  /// No description provided for @flutterContent5Image8Title.
  ///
  /// In es, this message translates to:
  /// **'Eventos:'**
  String get flutterContent5Image8Title;

  /// No description provided for @flutterContent5Image8Description.
  ///
  /// In es, this message translates to:
  /// **'Emails, WhatsApp o noticias que llegan durante la partida.'**
  String get flutterContent5Image8Description;

  /// No description provided for @flutterContent5Image9Title.
  ///
  /// In es, this message translates to:
  /// **'Resultados:'**
  String get flutterContent5Image9Title;

  /// No description provided for @flutterContent5Image9Description.
  ///
  /// In es, this message translates to:
  /// **'Al terminar, el jugador ve su puntuación en cada competencia.'**
  String get flutterContent5Image9Description;

  /// No description provided for @flutterContent5Image10Title.
  ///
  /// In es, this message translates to:
  /// **'Módulo de IA:'**
  String get flutterContent5Image10Title;

  /// No description provided for @flutterContent5Image10Description.
  ///
  /// In es, this message translates to:
  /// **'Personajes conversacionales con OpenAI que evalúan al jugador en cada fase.'**
  String get flutterContent5Image10Description;

  /// No description provided for @flutterContent5Image11Title.
  ///
  /// In es, this message translates to:
  /// **'Evaluación con IA:'**
  String get flutterContent5Image11Title;

  /// No description provided for @flutterContent5Image11Description.
  ///
  /// In es, this message translates to:
  /// **'Competencias valoradas por la IA, la conversación y preguntas para el debate.'**
  String get flutterContent5Image11Description;

  /// No description provided for @flutterContent5Image12Title.
  ///
  /// In es, this message translates to:
  /// **'CEO Challenge:'**
  String get flutterContent5Image12Title;

  /// No description provided for @flutterContent5Image12Description.
  ///
  /// In es, this message translates to:
  /// **'Simulador de empresa a cinco años; cada edificio es un área de decisión.'**
  String get flutterContent5Image12Description;

  /// No description provided for @flutterContent5Image13Title.
  ///
  /// In es, this message translates to:
  /// **'Panel del gestor:'**
  String get flutterContent5Image13Title;

  /// No description provided for @flutterContent5Image13Description.
  ///
  /// In es, this message translates to:
  /// **'Clasificación, beneficios y cuota de mercado de cada equipo frente a la competencia.'**
  String get flutterContent5Image13Description;

  /// No description provided for @flutterContent6Title.
  ///
  /// In es, this message translates to:
  /// **'· Liflow 2025 - Actualidad'**
  String get flutterContent6Title;

  /// No description provided for @flutterContent6Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Proyecto propio en desarrollo: app Android para organizar el día, pensada para personas con TDAH. Avisa con una alarma a pantalla completa y un avatar Live2D acompaña al usuario mientras hace cada tarea. Arquitectura limpia por capas y tests.'**
  String get flutterContent6Subtitle;

  /// No description provided for @flutterContent6Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'Riverpod, Hive, Kotlin (alarmas nativas), Live2D, reconocimiento de voz.'**
  String get flutterContent6Tecnologies;

  /// No description provided for @flutterContent6Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Ajustes:'**
  String get flutterContent6Image1Title;

  /// No description provided for @flutterContent6Image1Description.
  ///
  /// In es, this message translates to:
  /// **'Rutinas, idioma, avatar y tipo de aviso: sonido, voz o silencio.'**
  String get flutterContent6Image1Description;

  /// No description provided for @flutterContent6Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Pomodoro:'**
  String get flutterContent6Image2Title;

  /// No description provided for @flutterContent6Image2Description.
  ///
  /// In es, this message translates to:
  /// **'Temporizador con los pasos de la tarea y la hora de fin.'**
  String get flutterContent6Image2Description;

  /// No description provided for @flutterContent6Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Nueva tarea:'**
  String get flutterContent6Image3Title;

  /// No description provided for @flutterContent6Image3Description.
  ///
  /// In es, this message translates to:
  /// **'Fecha, repetición, duración e icono; la alarma suena a su hora.'**
  String get flutterContent6Image3Description;

  /// No description provided for @flutterContent6Image4Title.
  ///
  /// In es, this message translates to:
  /// **'Tareas del día:'**
  String get flutterContent6Image4Title;

  /// No description provided for @flutterContent6Image4Description.
  ///
  /// In es, this message translates to:
  /// **'La semana a mano y un avatar Live2D animado que acompaña.'**
  String get flutterContent6Image4Description;

  /// No description provided for @flutterContent6Image5Title.
  ///
  /// In es, this message translates to:
  /// **'Avatares:'**
  String get flutterContent6Image5Title;

  /// No description provided for @flutterContent6Image5Description.
  ///
  /// In es, this message translates to:
  /// **'Modelos Live2D intercambiables, cargados en un WebView.'**
  String get flutterContent6Image5Description;

  /// No description provided for @flutterContent6Image6Title.
  ///
  /// In es, this message translates to:
  /// **'Crear por voz:'**
  String get flutterContent6Image6Title;

  /// No description provided for @flutterContent6Image6Description.
  ///
  /// In es, this message translates to:
  /// **'«Comprar pan mañana a las 12» y la tarea queda creada.'**
  String get flutterContent6Image6Description;

  /// No description provided for @unityName.
  ///
  /// In es, this message translates to:
  /// **'UNITY'**
  String get unityName;

  /// No description provided for @unityContent8Title.
  ///
  /// In es, this message translates to:
  /// **'· App Triciclo 2023'**
  String get unityContent8Title;

  /// No description provided for @unityContent8Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Cambio de look de la app diseñada para interactuar con un triciclo, el usuario mientras juega y mueve el volante, también lo hace en la app. Se han añadido, luces, terreno, decoraciones, sistemas de clima, tráfico, señales... E implementación a la plataforma de flutter con recogida de datos.'**
  String get unityContent8Subtitle;

  /// No description provided for @unityContent8Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'Migración a URP con cocinado de luces y optimización de texturas.'**
  String get unityContent8Tecnologies;

  /// No description provided for @unityContent8UrlText1.
  ///
  /// In es, this message translates to:
  /// **'Enlace a noticia'**
  String get unityContent8UrlText1;

  /// No description provided for @unityContent8Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Inicio:'**
  String get unityContent8Image1Title;

  /// No description provided for @unityContent8Image1Description.
  ///
  /// In es, this message translates to:
  /// **'La aplicación recoge información útil del usuario.'**
  String get unityContent8Image1Description;

  /// No description provided for @unityContent8Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Juego:'**
  String get unityContent8Image2Title;

  /// No description provided for @unityContent8Image2Description.
  ///
  /// In es, this message translates to:
  /// **'El usuario se sumerge en una ciudad virtual creada para mejorar las habilidades en tráfico.'**
  String get unityContent8Image2Description;

  /// No description provided for @unityContent8Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Cambio de clima:'**
  String get unityContent8Image3Title;

  /// No description provided for @unityContent8Image3Description.
  ///
  /// In es, this message translates to:
  /// **'Para hacer algo más dinámico el recorrido, se han añadido distintas zonas donde cambia el clima/paisaje.'**
  String get unityContent8Image3Description;

  /// No description provided for @unityContent7Title.
  ///
  /// In es, this message translates to:
  /// **'· App Intelect 2022'**
  String get unityContent7Title;

  /// No description provided for @unityContent7Subtitle.
  ///
  /// In es, this message translates to:
  /// **'App creada para el famoso juego Intelect de la empresa Falomir. En ella, se utiliza una inteligencia artificial para validar las palabras formadas en el tablero y regular así la partida. La app cuenta los puntos obtenidos por cada jugador, cambia de turno y finaliza la partida si las condiciones se cumplen. Aquí solamente he trabajado la parte front de la app.'**
  String get unityContent7Subtitle;

  /// No description provided for @unityContent7UrlText1.
  ///
  /// In es, this message translates to:
  /// **'App en la Play Store - Próximamente.'**
  String get unityContent7UrlText1;

  /// No description provided for @unityContent7Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'Open CV, Inteligencia Artificial.'**
  String get unityContent7Tecnologies;

  /// No description provided for @unityContent7Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Selección Tablero:'**
  String get unityContent7Image1Title;

  /// No description provided for @unityContent7Image1Description.
  ///
  /// In es, this message translates to:
  /// **'La app permite seleccionar entre los distintos tableros de los que dispone el juego Intelect.'**
  String get unityContent7Image1Description;

  /// No description provided for @unityContent7Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Recogida de datos:'**
  String get unityContent7Image2Title;

  /// No description provided for @unityContent7Image2Description.
  ///
  /// In es, this message translates to:
  /// **'Mediante una foto al tablero, la IA procesa las letras que hay en él y verifica la palabra encontrada con la RAE.'**
  String get unityContent7Image2Description;

  /// No description provided for @unityContent7Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Interpretación IA:'**
  String get unityContent7Image3Title;

  /// No description provided for @unityContent7Image3Description.
  ///
  /// In es, this message translates to:
  /// **'Una vez la IA válida la palabra, se contabilizan los puntos en la app. Permitiendo al usuario disfrutar del juego sin preocuparse por el conteo.'**
  String get unityContent7Image3Description;

  /// No description provided for @unityContent6Title.
  ///
  /// In es, this message translates to:
  /// **'· App Dulk Falla 2022'**
  String get unityContent6Title;

  /// No description provided for @unityContent6Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Aplicación sencilla creada en la pandemia para poder visualizar la falla creada por el artista Dulk, ya que no se podía exponer por las restricciones. En ella se muestra información sobre el autor, la falla e ilustraciones que han servido como base para crearla. Además al estar inspirada en animales salvajes, la aplicación contiene un pequeño desglose de cada uno de ellos con información relevante.'**
  String get unityContent6Subtitle;

  /// No description provided for @unityContent6UrlText1.
  ///
  /// In es, this message translates to:
  /// **'Play Store'**
  String get unityContent6UrlText1;

  /// No description provided for @unityContent6Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'ArCore, ARKit, AWS, Google LowPoly API .'**
  String get unityContent6Tecnologies;

  /// No description provided for @unityContent6Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Falla'**
  String get unityContent6Image1Title;

  /// No description provided for @unityContent6Image1Description.
  ///
  /// In es, this message translates to:
  /// **'La falla podemos verla en 2D a modo dibujo o usando realidad aumentada visualizando el modelo en 3D.'**
  String get unityContent6Image1Description;

  /// No description provided for @unityContent6Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Arte:'**
  String get unityContent6Image2Title;

  /// No description provided for @unityContent6Image2Description.
  ///
  /// In es, this message translates to:
  /// **'El artista se ha inspirado en varios animales para crear la falla, los ha ilustrado y plasmado en la app.'**
  String get unityContent6Image2Description;

  /// No description provided for @unityContent6Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Información:'**
  String get unityContent6Image3Title;

  /// No description provided for @unityContent6Image3Description.
  ///
  /// In es, this message translates to:
  /// **'Los animales elegidos para la falla, son animales en peligro de extinción y en la app se habla de ellos y de los problemas que tienen.'**
  String get unityContent6Image3Description;

  /// No description provided for @unityContent5Title.
  ///
  /// In es, this message translates to:
  /// **'· App estudio de las emociones 2021'**
  String get unityContent5Title;

  /// No description provided for @unityContent5Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Aplicación creada para poder medir las emociones del usuario al jugar. El juego realiza una serie de preguntas creadas por un psicólogo, mientras el usuario juega en una escena 2D. La aplicación analiza lo que el usuario dice y lo interpreta, mandando la información procesada a un servidor. Además de sacar un cómputo global de la emoción predominante del usuario al jugar una partida. '**
  String get unityContent5Subtitle;

  /// No description provided for @unityContent5Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'Google Cloud, WitAi, Vuforia, Firebase.'**
  String get unityContent5Tecnologies;

  /// No description provided for @unityContent5Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Intro:'**
  String get unityContent5Image1Title;

  /// No description provided for @unityContent5Image1Description.
  ///
  /// In es, this message translates to:
  /// **'El juego ya pregunta al usuario como se encuentra, aunque el análisis posterior no depende de la respuesta.'**
  String get unityContent5Image1Description;

  /// No description provided for @unityContent5Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Juego Castillo:'**
  String get unityContent5Image2Title;

  /// No description provided for @unityContent5Image2Description.
  ///
  /// In es, this message translates to:
  /// **'La IA le hace una serie de preguntas al usuario las cuales van desbloqueando personajes o partes de la escena, así como, minijuegos.'**
  String get unityContent5Image2Description;

  /// No description provided for @unityContent5Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Juego Árbol:'**
  String get unityContent5Image3Title;

  /// No description provided for @unityContent5Image3Description.
  ///
  /// In es, this message translates to:
  /// **'Misma dinámica que la anterior, pero con distinto paisaje y minijuegos.'**
  String get unityContent5Image3Description;

  /// No description provided for @unityContent4Title.
  ///
  /// In es, this message translates to:
  /// **'· App ClipsAR 2020'**
  String get unityContent4Title;

  /// No description provided for @unityContent4Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Aplicación sencilla que permite hacer videos y fotos a objetos 3D usando la Realidad Aumentada. Dispone de muchos modelos animados y recursos con los que el usuario podrá crear momentos divertidos y dinámicos.'**
  String get unityContent4Subtitle;

  /// No description provided for @unityContent4UrlText1.
  ///
  /// In es, this message translates to:
  /// **'Video Demostrativo'**
  String get unityContent4UrlText1;

  /// No description provided for @unityContent4UrlText2.
  ///
  /// In es, this message translates to:
  /// **'App en la Play Store'**
  String get unityContent4UrlText2;

  /// No description provided for @unityContent4Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'ArCore, ARKit, AWS, Google LowPoly API.'**
  String get unityContent4Tecnologies;

  /// No description provided for @unityContent4Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Tutorial:'**
  String get unityContent4Image1Title;

  /// No description provided for @unityContent4Image1Description.
  ///
  /// In es, this message translates to:
  /// **'Interfaz simple, con variación del botón central con el que se pueden hacer fotos o videos de la aplicación.'**
  String get unityContent4Image1Description;

  /// No description provided for @unityContent4Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Categoría:'**
  String get unityContent4Image2Title;

  /// No description provided for @unityContent4Image2Description.
  ///
  /// In es, this message translates to:
  /// **'Previsualización del detalle de una de las categorías a elegir. Son modelos 3D con animaciones y alguna variacion de color.'**
  String get unityContent4Image2Description;

  /// No description provided for @unityContent4Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Escena AR:'**
  String get unityContent4Image3Title;

  /// No description provided for @unityContent4Image3Description.
  ///
  /// In es, this message translates to:
  /// **'El usuario puede elegir entre una gran variedad de objetos 3D y plasmarlos en la escena. Puede rotarlos, cambiarles el tamaño o incluso hacer que se muevan por un recorrido.'**
  String get unityContent4Image3Description;

  /// No description provided for @unityContent3Title.
  ///
  /// In es, this message translates to:
  /// **'· Minijuegos 2D y 3D con interacción con juguetes reales 2018 - 2023.'**
  String get unityContent3Title;

  /// No description provided for @unityContent3Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Varios mini juegos creados con la finalidad de integrar los juguetes tradicionales (Muñecas, puzzles, batería...) con las nuevas tecnologías. Además permite obtener información valiosa del usuario como por ejemplo su estado de ánimo, sus gustos o el tiempo de juego.'**
  String get unityContent3Subtitle;

  /// No description provided for @unityContent3UrlText1.
  ///
  /// In es, this message translates to:
  /// **'Juego de Muñecas'**
  String get unityContent3UrlText1;

  /// No description provided for @unityContent3UrlText2.
  ///
  /// In es, this message translates to:
  /// **'Inteligencia Artificial y los juegos tradicionales'**
  String get unityContent3UrlText2;

  /// No description provided for @unityContent3Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'Vuforia, Google AI, Chatbot, Inteligencia Artificial, ARCore, ARKit.'**
  String get unityContent3Tecnologies;

  /// No description provided for @unityContent3Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Batalla musical:'**
  String get unityContent3Image1Title;

  /// No description provided for @unityContent3Image1Description.
  ///
  /// In es, this message translates to:
  /// **'Programa capaz de interpretar el sonido generado por el usuario con una batería de juguete y usarlo para golpear al enemigo.'**
  String get unityContent3Image1Description;

  /// No description provided for @unityContent3Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Escenarios que cobran vida v1:'**
  String get unityContent3Image2Title;

  /// No description provided for @unityContent3Image2Description.
  ///
  /// In es, this message translates to:
  /// **'El usuario monta un puzzle de juguete, lo enfoca y se recrea el puzzle en el escenario 3D.'**
  String get unityContent3Image2Description;

  /// No description provided for @unityContent3Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Tamagotchi:'**
  String get unityContent3Image3Title;

  /// No description provided for @unityContent3Image3Description.
  ///
  /// In es, this message translates to:
  /// **'El usuario habla con la IA y esta actúa en función de las emociones interpretadas.'**
  String get unityContent3Image3Description;

  /// No description provided for @unityContent3Image4Title.
  ///
  /// In es, this message translates to:
  /// **'Juegos Arcade:'**
  String get unityContent3Image4Title;

  /// No description provided for @unityContent3Image4Description.
  ///
  /// In es, this message translates to:
  /// **'Mediante la IA de Google la app, reconoce el juguete e inicia el mini juego.'**
  String get unityContent3Image4Description;

  /// No description provided for @unityContent3Image5Title.
  ///
  /// In es, this message translates to:
  /// **'Tarjetas:'**
  String get unityContent3Image5Title;

  /// No description provided for @unityContent3Image5Description.
  ///
  /// In es, this message translates to:
  /// **'La app, reconoce la tarjeta y la asocia con una emoción. El usuario al enfocar el reverso de la tarjeta, debe de elegir la cara con la emoción detectada.'**
  String get unityContent3Image5Description;

  /// No description provided for @unityContent3Image6Title.
  ///
  /// In es, this message translates to:
  /// **'Jugando con muñecas:'**
  String get unityContent3Image6Title;

  /// No description provided for @unityContent3Image6Description.
  ///
  /// In es, this message translates to:
  /// **'El usuario interactúa con la muñeca en un espacio de realidad aumentada. La app solo se lanza al reconocer la muñeca.'**
  String get unityContent3Image6Description;

  /// No description provided for @unityContent3Image7Title.
  ///
  /// In es, this message translates to:
  /// **'Escenarios que cobran vida v2:'**
  String get unityContent3Image7Title;

  /// No description provided for @unityContent3Image7Description.
  ///
  /// In es, this message translates to:
  /// **'El usuario monta un puzzle de juguete, enfoca el puzzle y se recrea el escenario en 3D.'**
  String get unityContent3Image7Description;

  /// No description provided for @unityContent3Image8Title.
  ///
  /// In es, this message translates to:
  /// **'Escenarios que cobran vida v3:'**
  String get unityContent3Image8Title;

  /// No description provided for @unityContent3Image8Description.
  ///
  /// In es, this message translates to:
  /// **'Segunda parte del proyecto, el usuario monta un puzzle de juguete, enfoca el puzzle y se recrea el escenario en 3D.'**
  String get unityContent3Image8Description;

  /// No description provided for @unityContent3Image9Title.
  ///
  /// In es, this message translates to:
  /// **'Batalla musical v2:'**
  String get unityContent3Image9Title;

  /// No description provided for @unityContent3Image9Description.
  ///
  /// In es, this message translates to:
  /// **'Mini juego que permite calibrar una batería y jugar en base al sonido registrado.'**
  String get unityContent3Image9Description;

  /// No description provided for @unityContent2Title.
  ///
  /// In es, this message translates to:
  /// **'· App AR Demostrador para SAMT Sudoe 2019'**
  String get unityContent2Title;

  /// No description provided for @unityContent2Subtitle.
  ///
  /// In es, this message translates to:
  /// **'La aplicación permite interactuar con los demostradores del campo de la fabricación aditiva. Para ello, utiliza la realidad aumentada para identificar los distintos demostradores y mostrar información sobre ellos. Esta aplicación se usó en un evento demostrativo.'**
  String get unityContent2Subtitle;

  /// No description provided for @unityContent2UrlText1.
  ///
  /// In es, this message translates to:
  /// **'Video Conferencia'**
  String get unityContent2UrlText1;

  /// No description provided for @unityContent2UrlText2.
  ///
  /// In es, this message translates to:
  /// **'App en la Play Store'**
  String get unityContent2UrlText2;

  /// No description provided for @unityContent2Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'Vuforia, MediaPlayer, Traducciones'**
  String get unityContent2Tecnologies;

  /// No description provided for @unityContent2Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Menú inicial:'**
  String get unityContent2Image1Title;

  /// No description provided for @unityContent2Image1Description.
  ///
  /// In es, this message translates to:
  /// **'La app dispone de Realidad aumentada, enlaces de interés y tutoriales. Además está traducida a 5 idiomas.'**
  String get unityContent2Image1Description;

  /// No description provided for @unityContent2Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Demostradores:'**
  String get unityContent2Image2Title;

  /// No description provided for @unityContent2Image2Description.
  ///
  /// In es, this message translates to:
  /// **'Listado de los demostradores usados por la empresa, cada uno dispone de información concreta, modelos y videos.'**
  String get unityContent2Image2Description;

  /// No description provided for @unityContent2Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Ejemplo visualización:'**
  String get unityContent2Image3Title;

  /// No description provided for @unityContent2Image3Description.
  ///
  /// In es, this message translates to:
  /// **'Microestructura de la impresión del material elegido, el usuario puede rotar y ver la estructura.'**
  String get unityContent2Image3Description;

  /// No description provided for @unityContent1Title.
  ///
  /// In es, this message translates to:
  /// **'· App AR Ayuda a personas dependientes 2018'**
  String get unityContent1Title;

  /// No description provided for @unityContent1Subtitle.
  ///
  /// In es, this message translates to:
  /// **'La aplicación se desarrolló con la finalidad de ayudar a personas dependientes que necesitan ayuda en su día a día. La app conectaba con una base de datos externa y avisaba al paciente de la hora de la toma de su medicación o de una cita médica. Además, si se escaneaba el medicamento con el dispositivo, se obtenía la información asociada a este así como la dosis que debía de tomar.'**
  String get unityContent1Subtitle;

  /// No description provided for @unityContent1UrlText1.
  ///
  /// In es, this message translates to:
  /// **'Prezi de la app'**
  String get unityContent1UrlText1;

  /// No description provided for @unityContent1Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'MySQL, SQLite, Vuforia.'**
  String get unityContent1Tecnologies;

  /// No description provided for @unityContent1Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Información:'**
  String get unityContent1Image1Title;

  /// No description provided for @unityContent1Image1Description.
  ///
  /// In es, this message translates to:
  /// **'Datos obtenidos al identificar mediante vuforia el envase de la medicación. Estos datos se obtienen de una base de datos, donde se recoge la dosis y la hora de la toma.'**
  String get unityContent1Image1Description;

  /// No description provided for @unityContent1Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Tutorial:'**
  String get unityContent1Image2Title;

  /// No description provided for @unityContent1Image2Description.
  ///
  /// In es, this message translates to:
  /// **'La aplicación dispone de un tutorial integrado para que el paciente pueda entender en todo momento cómo funciona.'**
  String get unityContent1Image2Description;

  /// No description provided for @unityContent1Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones:'**
  String get unityContent1Image3Title;

  /// No description provided for @unityContent1Image3Description.
  ///
  /// In es, this message translates to:
  /// **'El usuario recibirá notificaciones cuando deba de tomar una dosis o tenga un evento importante.'**
  String get unityContent1Image3Description;

  /// No description provided for @solidityName.
  ///
  /// In es, this message translates to:
  /// **'SOLIDITY'**
  String get solidityName;

  /// No description provided for @solidityContent1Title.
  ///
  /// In es, this message translates to:
  /// **'· Proyecto Fuguland  2021 - 2022.'**
  String get solidityContent1Title;

  /// No description provided for @solidityContent1Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Juego NFT basado en explorador web. He creando el universo de Fuguland y su historia, además de la parte de Blockchain (Smart Contracts), la parte web(React), el Whitepaper y las dinámicas del juego.'**
  String get solidityContent1Subtitle;

  /// No description provided for @solidityContent1Tecnologies.
  ///
  /// In es, this message translates to:
  /// **'Ganache, Smart Contracts (NFTs, Coins, Game), React, Blockchain y la testnet de Binance.'**
  String get solidityContent1Tecnologies;

  /// No description provided for @solidityContent1Image1Title.
  ///
  /// In es, this message translates to:
  /// **'Fugus:'**
  String get solidityContent1Image1Title;

  /// No description provided for @solidityContent1Image1Description.
  ///
  /// In es, this message translates to:
  /// **'Son unos de los NFTs de este juego. Ellos viajarán por el fondo marino y obtendrán jugosas recompensas en el token.'**
  String get solidityContent1Image1Description;

  /// No description provided for @solidityContent1Image2Title.
  ///
  /// In es, this message translates to:
  /// **'Whitepaper:'**
  String get solidityContent1Image2Title;

  /// No description provided for @solidityContent1Image2Description.
  ///
  /// In es, this message translates to:
  /// **'Presentación del proyecto, Tokenomics, dinámicas de juego, quema de NFTs, ROI, Presales, Roadmap ...'**
  String get solidityContent1Image2Description;

  /// No description provided for @solidityContent1Image3Title.
  ///
  /// In es, this message translates to:
  /// **'Smart Contract NFT:'**
  String get solidityContent1Image3Title;

  /// No description provided for @solidityContent1Image3Description.
  ///
  /// In es, this message translates to:
  /// **'Contato del NFT estrella (Fugu), aunque el proyecto tiene muchos más.'**
  String get solidityContent1Image3Description;

  /// No description provided for @contactError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo enviar el mensaje. Inténtalo más tarde.'**
  String get contactError;

  /// No description provided for @contactInvalidEmail.
  ///
  /// In es, this message translates to:
  /// **'Email no válido'**
  String get contactInvalidEmail;

  /// No description provided for @contactNotConfigured.
  ///
  /// In es, this message translates to:
  /// **'El formulario de contacto no está disponible.'**
  String get contactNotConfigured;

  /// No description provided for @contactText.
  ///
  /// In es, this message translates to:
  /// **'Contacto'**
  String get contactText;

  /// No description provided for @contactText2.
  ///
  /// In es, this message translates to:
  /// **'Si estás interesado en mis servicios o simplemente quieres hablar sobre algún proyecto puedes contactar conmigo en:'**
  String get contactText2;

  /// No description provided for @contactAlternativeText.
  ///
  /// In es, this message translates to:
  /// **'O puedes escribirme por aquí'**
  String get contactAlternativeText;

  /// No description provided for @askName.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo te llamas?'**
  String get askName;

  /// No description provided for @nameText.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get nameText;

  /// No description provided for @askEmail.
  ///
  /// In es, this message translates to:
  /// **'¿Cuál es tu email?'**
  String get askEmail;

  /// No description provided for @emailText.
  ///
  /// In es, this message translates to:
  /// **'Email'**
  String get emailText;

  /// No description provided for @messageText.
  ///
  /// In es, this message translates to:
  /// **'Mensaje'**
  String get messageText;

  /// No description provided for @symbolText.
  ///
  /// In es, this message translates to:
  /// **' *'**
  String get symbolText;

  /// No description provided for @emailSended.
  ///
  /// In es, this message translates to:
  /// **'Email enviado.'**
  String get emailSended;

  /// No description provided for @contactAction.
  ///
  /// In es, this message translates to:
  /// **'Contactar'**
  String get contactAction;

  /// No description provided for @formEmptyField.
  ///
  /// In es, this message translates to:
  /// **'No puede quedar el campo vacío.'**
  String get formEmptyField;

  /// No description provided for @textVersionLink.
  ///
  /// In es, this message translates to:
  /// **'Versión texto / CV'**
  String get textVersionLink;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
