import 'package:curriculum_web/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Texto traducido: se resuelve con el `AppLocalizations` del contexto.
typedef L10nText = String Function(AppLocalizations l);

/// Tamaño de las miniaturas en escritorio.
enum ProjectImageShape {
  /// Capturas web/escritorio.
  landscape(Size(450, 250)),

  /// Capturas de apps móviles.
  portrait(Size(250, 350));

  const ProjectImageShape(this.size);
  final Size size;
}

class ProjectLink {
  /// `null` = texto subrayado sin enlace.
  final String? url;
  final L10nText text;
  const ProjectLink({required this.url, required this.text});
}

class ProjectImage {
  final String path;
  final L10nText title;
  final L10nText description;
  const ProjectImage(this.path, this.title, this.description);
}

class Project {
  final L10nText title;
  final L10nText subtitle;

  /// `null` = no se muestra el bloque de tecnologías.
  final L10nText? technologies;
  final List<ProjectLink> links;
  final List<ProjectImage> images;
  final ProjectImageShape shape;

  const Project({
    required this.title,
    required this.subtitle,
    required this.technologies,
    required this.links,
    required this.images,
    required this.shape,
  });
}

class ProjectSection {
  final String iconPath;
  final L10nText name;

  /// El más reciente primero.
  final List<Project> projects;

  const ProjectSection({
    required this.iconPath,
    required this.name,
    required this.projects,
  });
}

String _playStore(AppLocalizations _) => 'Play Store';
String _appStore(AppLocalizations _) => 'App Store';
String _inmertechPortal(AppLocalizations _) => 'Portal Inmertech';
String _inmertechDemos(AppLocalizations _) => 'Demos Inmertech';

/// Secciones de la pestaña Proyectos, en orden de aparición.
/// Para añadir un proyecto: skill `add-project`.
final List<ProjectSection> projectSections = [
  ProjectSection(
    iconPath: 'assets/icons/flutter.png',
    name: (l) => l.flutterName,
    projects: [
      Project(
        title: (l) => l.flutterContent6Title,
        subtitle: (l) => l.flutterContent6Subtitle,
        technologies: (l) => l.flutterContent6Tecnologies,
        links: const [],
        images: [
          ProjectImage('assets/photos/flutter/liflow/0_tasks.jpg',
              (l) => l.flutterContent6Image4Title, (l) => l.flutterContent6Image4Description),
          ProjectImage('assets/photos/flutter/liflow/1_pomodoro.jpg',
              (l) => l.flutterContent6Image2Title, (l) => l.flutterContent6Image2Description),
          ProjectImage('assets/photos/flutter/liflow/2_voice.jpg',
              (l) => l.flutterContent6Image6Title, (l) => l.flutterContent6Image6Description),
          ProjectImage('assets/photos/flutter/liflow/3_new_task.jpg',
              (l) => l.flutterContent6Image3Title, (l) => l.flutterContent6Image3Description),
          ProjectImage('assets/photos/flutter/liflow/4_other_avatar.jpg',
              (l) => l.flutterContent6Image5Title, (l) => l.flutterContent6Image5Description),
          ProjectImage('assets/photos/flutter/liflow/5_settings.jpg',
              (l) => l.flutterContent6Image1Title, (l) => l.flutterContent6Image1Description),
        ],
        shape: ProjectImageShape.portrait,
      ),
      Project(
        title: (l) => l.flutterContent5Title,
        subtitle: (l) => l.flutterContent5Subtitle,
        technologies: (l) => l.flutterContent5Tecnologies,
        links: const [
          ProjectLink(url: 'https://playinmertech.com/', text: _inmertechPortal),
          ProjectLink(
              url: 'https://playinmertech.com/sim-demos', text: _inmertechDemos),
        ],
        images: [
          ProjectImage('assets/photos/flutter/inmertech/0_login.jpg',
              (l) => l.flutterContent5Image1Title, (l) => l.flutterContent5Image1Description),
          ProjectImage('assets/photos/flutter/inmertech/1_portal_page.jpg',
              (l) => l.flutterContent5Image2Title, (l) => l.flutterContent5Image2Description),
          ProjectImage('assets/photos/flutter/inmertech/2_game_detail.jpg',
              (l) => l.flutterContent5Image3Title, (l) => l.flutterContent5Image3Description),
          ProjectImage('assets/photos/flutter/inmertech/3_reporting_pdf.jpg',
              (l) => l.flutterContent5Image4Title, (l) => l.flutterContent5Image4Description),
          ProjectImage('assets/photos/flutter/inmertech/4_sim_preview.jpg',
              (l) => l.flutterContent5Image5Title, (l) => l.flutterContent5Image5Description),
          ProjectImage('assets/photos/flutter/inmertech/5_visual_novel_preview.jpg',
              (l) => l.flutterContent5Image6Title, (l) => l.flutterContent5Image6Description),
          ProjectImage('assets/photos/flutter/inmertech/6_decision_view.jpg',
              (l) => l.flutterContent5Image7Title, (l) => l.flutterContent5Image7Description),
          ProjectImage('assets/photos/flutter/inmertech/7_example_event.jpg',
              (l) => l.flutterContent5Image8Title, (l) => l.flutterContent5Image8Description),
          ProjectImage('assets/photos/flutter/inmertech/8_results_view.jpg',
              (l) => l.flutterContent5Image9Title, (l) => l.flutterContent5Image9Description),
          ProjectImage('assets/photos/flutter/inmertech/9_ia_chat.jpg',
              (l) => l.flutterContent5Image10Title, (l) => l.flutterContent5Image10Description),
          ProjectImage('assets/photos/flutter/inmertech/10_ia_admin.jpg',
              (l) => l.flutterContent5Image11Title, (l) => l.flutterContent5Image11Description),
          ProjectImage('assets/photos/flutter/inmertech/11_ceo_ciudad.jpg',
              (l) => l.flutterContent5Image12Title, (l) => l.flutterContent5Image12Description),
          ProjectImage('assets/photos/flutter/inmertech/12_ceo_panel.jpg',
              (l) => l.flutterContent5Image13Title, (l) => l.flutterContent5Image13Description),
        ],
        shape: ProjectImageShape.landscape,
      ),
      Project(
        title: (l) => l.flutterContent4Title,
        subtitle: (l) => l.flutterContent4Subtitle,
        technologies: (l) => l.flutterContent4Tecnologies,
        links: const [
          ProjectLink(
              url: 'https://play.google.com/store/apps/details?id=com.petitc.es.app',
              text: _playStore),
          ProjectLink(
              url: 'https://apps.apple.com/us/app/petit-your-pets-app/id1660540565',
              text: _appStore),
        ],
        images: [
          ProjectImage('assets/photos/flutter/petit/sign_up.png',
              (l) => l.flutterContent4Image1Title, (l) => l.flutterContent4Image1Description),
          ProjectImage('assets/photos/flutter/petit/pincode.png',
              (l) => l.flutterContent4Image2Title, (l) => l.flutterContent4Image2Description),
          ProjectImage('assets/photos/flutter/petit/login.png',
              (l) => l.flutterContent4Image3Title, (l) => l.flutterContent4Image3Description),
          ProjectImage('assets/photos/flutter/petit/event.png',
              (l) => l.flutterContent4Image4Title, (l) => l.flutterContent4Image4Description),
          ProjectImage('assets/photos/flutter/petit/ranking.png',
              (l) => l.flutterContent4Image5Title, (l) => l.flutterContent4Image5Description),
          ProjectImage('assets/photos/flutter/petit/voting.png',
              (l) => l.flutterContent4Image6Title, (l) => l.flutterContent4Image6Description),
          ProjectImage('assets/photos/flutter/petit/chat_global.png',
              (l) => l.flutterContent4Image7Title, (l) => l.flutterContent4Image7Description),
          ProjectImage('assets/photos/flutter/petit/chat_group.png',
              (l) => l.flutterContent4Image8Title, (l) => l.flutterContent4Image8Description),
          ProjectImage('assets/photos/flutter/petit/chat_person.png',
              (l) => l.flutterContent4Image9Title, (l) => l.flutterContent4Image9Description),
          ProjectImage('assets/photos/flutter/petit/profile.png',
              (l) => l.flutterContent4Image10Title, (l) => l.flutterContent4Image10Description),
          ProjectImage('assets/photos/flutter/petit/edit_profile.png',
              (l) => l.flutterContent4Image11Title, (l) => l.flutterContent4Image11Description),
          ProjectImage('assets/photos/flutter/petit/settings.png',
              (l) => l.flutterContent4Image12Title, (l) => l.flutterContent4Image12Description),
        ],
        shape: ProjectImageShape.portrait,
      ),
      Project(
        title: (l) => l.flutterContent3Title,
        subtitle: (l) => l.flutterContent3Subtitle,
        technologies: null,
        links: const [],
        images: [
          ProjectImage('assets/photos/flutter/web_curriculum/preview_1.png',
              (l) => l.flutterContent3Image1Title, (l) => l.flutterContent3Image1Description),
          ProjectImage('assets/photos/flutter/web_curriculum/preview_2.png',
              (l) => l.flutterContent3Image2Title, (l) => l.flutterContent3Image2Description),
          ProjectImage('assets/photos/flutter/web_curriculum/preview_3.png',
              (l) => l.flutterContent3Image3Title, (l) => l.flutterContent3Image3Description),
        ],
        shape: ProjectImageShape.landscape,
      ),
      Project(
        title: (l) => l.flutterContent2Title,
        subtitle: (l) => l.flutterContent2Subtitle,
        technologies: (l) => l.flutterContent2Tecnologies,
        links: [
          ProjectLink(
              url:
                  'https://www.aiju.es/2023/02/13/aiju-e-iti-trabajan-en-un-pasaporte-digital-para-juguetes-inteligentes-que-evitara-su-falsificacion-y-facilitara-su-reciclaje/',
              text: (l) => l.flutterContent2UrlText3),
          ProjectLink(
              url: 'https://www.aiju.es/proyectos/inteligencia-artificial-multisectorial/',
              text: (l) => l.flutterContent2UrlText2),
          ProjectLink(
              url: 'https://www.aiju.es/proyectos/cloud-api-sobre-inteligencia-artificial/',
              text: (l) => l.flutterContent2UrlText1),
        ],
        images: [
          ProjectImage('assets/photos/flutter/aiju_platform/login.png',
              (l) => l.flutterContent2Image1Title, (l) => l.flutterContent2Image1Description),
          ProjectImage('assets/photos/flutter/aiju_platform/init.png',
              (l) => l.flutterContent2Image2Title, (l) => l.flutterContent2Image2Description),
          ProjectImage('assets/photos/flutter/aiju_platform/init_2.png',
              (l) => l.flutterContent2Image3Title, (l) => l.flutterContent2Image3Description),
          ProjectImage('assets/photos/flutter/aiju_platform/chat_bot_detail.png',
              (l) => l.flutterContent2Image4Title, (l) => l.flutterContent2Image4Description),
          ProjectImage('assets/photos/flutter/aiju_platform/image_recognition.png',
              (l) => l.flutterContent2Image5Title, (l) => l.flutterContent2Image5Description),
          ProjectImage('assets/photos/flutter/aiju_platform/feeling_recognition.png',
              (l) => l.flutterContent2Image6Title, (l) => l.flutterContent2Image6Description),
          ProjectImage('assets/photos/flutter/aiju_platform/google_ai_recognition_2021.png',
              (l) => l.flutterContent2Image7Title, (l) => l.flutterContent2Image7Description),
          ProjectImage('assets/photos/flutter/aiju_platform/demo_info.png',
              (l) => l.flutterContent2Image8Title, (l) => l.flutterContent2Image8Description),
          ProjectImage('assets/photos/flutter/aiju_platform/proyect_structure.png',
              (l) => l.flutterContent2Image9Title, (l) => l.flutterContent2Image9Description),
        ],
        shape: ProjectImageShape.landscape,
      ),
      Project(
        title: (l) => l.flutterContent1Title,
        subtitle: (l) => l.flutterContent1Subtitle,
        technologies: (l) => l.flutterContent1Tecnologies,
        links: [
          ProjectLink(
              url:
                  'https://play.google.com/store/apps/details?id=com.listnology.shoppinglist&hl=es_419&gl=US',
              text: (l) => l.flutterContent1UrlText1),
        ],
        images: [
          ProjectImage('assets/photos/flutter/listnology/shopping_list.png',
              (l) => l.flutterContent1Image1Title, (l) => l.flutterContent1Image1Description),
          ProjectImage('assets/photos/flutter/listnology/categories.png',
              (l) => l.flutterContent1Image2Title, (l) => l.flutterContent1Image2Description),
          ProjectImage('assets/photos/flutter/listnology/create_share.png',
              (l) => l.flutterContent1Image3Title, (l) => l.flutterContent1Image3Description),
        ],
        shape: ProjectImageShape.portrait,
      ),
    ],
  ),
  ProjectSection(
    iconPath: 'assets/icons/unity.png',
    name: (l) => l.unityName,
    projects: [
      Project(
        title: (l) => l.unityContent8Title,
        subtitle: (l) => l.unityContent8Subtitle,
        technologies: (l) => l.unityContent8Tecnologies,
        links: [
          ProjectLink(
              url:
                  'https://www.informacion.es/alcoy/2023/05/17/juguetes-inteligencia-artificial-triciclos-tablets-87484422.html',
              text: (l) => l.unityContent8UrlText1),
        ],
        images: [
          ProjectImage('assets/photos/unity/trycicle/datos.jpeg',
              (l) => l.unityContent8Image1Title, (l) => l.unityContent8Image1Description),
          ProjectImage('assets/photos/unity/trycicle/triciclo.png',
              (l) => l.unityContent8Image2Title, (l) => l.unityContent8Image2Description),
          ProjectImage('assets/photos/unity/trycicle/triciclo_nieve.png',
              (l) => l.unityContent8Image3Title, (l) => l.unityContent8Image3Description),
        ],
        shape: ProjectImageShape.landscape,
      ),
      Project(
        title: (l) => l.unityContent7Title,
        subtitle: (l) => l.unityContent7Subtitle,
        technologies: (l) => l.unityContent7Tecnologies,
        // Sin ficha publicada: se muestra el texto sin enlace.
        links: [ProjectLink(url: null, text: (l) => l.unityContent7UrlText1)],
        images: [
          ProjectImage('assets/photos/unity/intelect/preview_1.png',
              (l) => l.unityContent7Image1Title, (l) => l.unityContent7Image1Description),
          ProjectImage('assets/photos/unity/intelect/preview_2.png',
              (l) => l.unityContent7Image2Title, (l) => l.unityContent7Image2Description),
          ProjectImage('assets/photos/unity/intelect/preview_3.png',
              (l) => l.unityContent7Image3Title, (l) => l.unityContent7Image3Description),
        ],
        shape: ProjectImageShape.portrait,
      ),
      Project(
        title: (l) => l.unityContent6Title,
        subtitle: (l) => l.unityContent6Subtitle,
        technologies: (l) => l.unityContent6Tecnologies,
        links: [
          ProjectLink(
              url: 'https://play.google.com/store/apps/details?id=com.laimprentacg.dulk',
              text: (l) => l.unityContent6UrlText1),
        ],
        images: [
          ProjectImage('assets/photos/unity/dulk/preview_1.png',
              (l) => l.unityContent6Image1Title, (l) => l.unityContent6Image1Description),
          ProjectImage('assets/photos/unity/dulk/preview_2.png',
              (l) => l.unityContent6Image2Title, (l) => l.unityContent6Image2Description),
          ProjectImage('assets/photos/unity/dulk/preview_3.png',
              (l) => l.unityContent6Image3Title, (l) => l.unityContent6Image3Description),
        ],
        shape: ProjectImageShape.portrait,
      ),
      Project(
        title: (l) => l.unityContent5Title,
        subtitle: (l) => l.unityContent5Subtitle,
        technologies: (l) => l.unityContent5Tecnologies,
        links: const [],
        images: [
          ProjectImage('assets/photos/unity/app_emotions/preview_3.png',
              (l) => l.unityContent5Image1Title, (l) => l.unityContent5Image1Description),
          ProjectImage('assets/photos/unity/app_emotions/preview_1.png',
              (l) => l.unityContent5Image2Title, (l) => l.unityContent5Image2Description),
          ProjectImage('assets/photos/unity/app_emotions/preview_2.png',
              (l) => l.unityContent5Image3Title, (l) => l.unityContent5Image3Description),
        ],
        shape: ProjectImageShape.landscape,
      ),
      Project(
        title: (l) => l.unityContent4Title,
        subtitle: (l) => l.unityContent4Subtitle,
        technologies: (l) => l.unityContent4Tecnologies,
        links: [
          ProjectLink(
              url: 'https://youtu.be/8xoEKQhVNn0',
              text: (l) => l.unityContent4UrlText1),
          ProjectLink(
              url: 'https://play.google.com/store/apps/details?id=com.j3.ClipAR',
              text: (l) => l.unityContent4UrlText2),
        ],
        images: [
          ProjectImage('assets/photos/unity/clips_ar/preview_2.png',
              (l) => l.unityContent4Image1Title, (l) => l.unityContent4Image1Description),
          ProjectImage('assets/photos/unity/clips_ar/preview_3.png',
              (l) => l.unityContent4Image2Title, (l) => l.unityContent4Image2Description),
          ProjectImage('assets/photos/unity/clips_ar/preview_1.png',
              (l) => l.unityContent4Image3Title, (l) => l.unityContent4Image3Description),
        ],
        shape: ProjectImageShape.portrait,
      ),
      Project(
        title: (l) => l.unityContent3Title,
        subtitle: (l) => l.unityContent3Subtitle,
        technologies: (l) => l.unityContent3Tecnologies,
        links: [
          ProjectLink(
              url:
                  'https://cadenaser.com/emisora/2020/01/06/radio_alicante/1578304065_069723.html',
              text: (l) => l.unityContent3UrlText1),
          ProjectLink(
              url: 'https://www.youtube.com/watch?v=7gP5xETRlEs',
              text: (l) => l.unityContent3UrlText2),
        ],
        images: [
          ProjectImage('assets/photos/unity/unity_games_aiju/tambor.png',
              (l) => l.unityContent3Image1Title, (l) => l.unityContent3Image1Description),
          ProjectImage('assets/photos/unity/unity_games_aiju/puzzles_2D.png',
              (l) => l.unityContent3Image2Title, (l) => l.unityContent3Image2Description),
          ProjectImage('assets/photos/unity/unity_games_aiju/baby_susu.png',
              (l) => l.unityContent3Image3Title, (l) => l.unityContent3Image3Description),
          ProjectImage('assets/photos/unity/unity_games_aiju/bike.png',
              (l) => l.unityContent3Image4Title, (l) => l.unityContent3Image4Description),
          ProjectImage('assets/photos/unity/unity_games_aiju/emotions.png',
              (l) => l.unityContent3Image5Title, (l) => l.unityContent3Image5Description),
          ProjectImage('assets/photos/unity/unity_games_aiju/paola_reina.png',
              (l) => l.unityContent3Image6Title, (l) => l.unityContent3Image6Description),
          ProjectImage('assets/photos/unity/unity_games_aiju/puzzles_3D.png',
              (l) => l.unityContent3Image7Title, (l) => l.unityContent3Image7Description),
          ProjectImage('assets/photos/unity/unity_games_aiju/puzzles_3D_2.png',
              (l) => l.unityContent3Image8Title, (l) => l.unityContent3Image8Description),
          ProjectImage('assets/photos/unity/unity_games_aiju/tambor_v2.png',
              (l) => l.unityContent3Image9Title, (l) => l.unityContent3Image9Description),
        ],
        shape: ProjectImageShape.landscape,
      ),
      Project(
        title: (l) => l.unityContent2Title,
        subtitle: (l) => l.unityContent2Subtitle,
        technologies: (l) => l.unityContent2Tecnologies,
        links: [
          ProjectLink(
              url: 'https://www.youtube.com/watch?v=kjnKK92kBfw',
              text: (l) => l.unityContent2UrlText1),
          ProjectLink(
              url: 'https://play.google.com/store/apps/details?id=com.j3.samtsudoe',
              text: (l) => l.unityContent2UrlText2),
        ],
        images: [
          ProjectImage('assets/photos/unity/samt_sudoe/preview_1.png',
              (l) => l.unityContent2Image1Title, (l) => l.unityContent2Image1Description),
          ProjectImage('assets/photos/unity/samt_sudoe/preview_2.png',
              (l) => l.unityContent2Image2Title, (l) => l.unityContent2Image2Description),
          ProjectImage('assets/photos/unity/samt_sudoe/preview_3.png',
              (l) => l.unityContent2Image3Title, (l) => l.unityContent2Image3Description),
        ],
        shape: ProjectImageShape.landscape,
      ),
      Project(
        title: (l) => l.unityContent1Title,
        subtitle: (l) => l.unityContent1Subtitle,
        technologies: (l) => l.unityContent1Tecnologies,
        links: [
          ProjectLink(
              url: 'https://prezi.com/view/xvHj7gW5UaQEfnYatchS/',
              text: (l) => l.unityContent1UrlText1),
        ],
        images: [
          ProjectImage('assets/photos/unity/tranquill_app/preview_1.png',
              (l) => l.unityContent1Image1Title, (l) => l.unityContent1Image1Description),
          ProjectImage('assets/photos/unity/tranquill_app/preview_2.png',
              (l) => l.unityContent1Image2Title, (l) => l.unityContent1Image2Description),
          ProjectImage('assets/photos/unity/tranquill_app/preview_3.png',
              (l) => l.unityContent1Image3Title, (l) => l.unityContent1Image3Description),
        ],
        shape: ProjectImageShape.landscape,
      ),
    ],
  ),
  ProjectSection(
    iconPath: 'assets/icons/solidity.png',
    name: (l) => l.solidityName,
    projects: [
      Project(
        title: (l) => l.solidityContent1Title,
        subtitle: (l) => l.solidityContent1Subtitle,
        technologies: (l) => l.solidityContent1Tecnologies,
        links: const [],
        images: [
          ProjectImage('assets/photos/solidity/fuguland/fugus.png',
              (l) => l.solidityContent1Image1Title, (l) => l.solidityContent1Image1Description),
          ProjectImage('assets/photos/solidity/fuguland/whitepaper_pvp.png',
              (l) => l.solidityContent1Image2Title, (l) => l.solidityContent1Image2Description),
          ProjectImage('assets/photos/solidity/fuguland/contract.png',
              (l) => l.solidityContent1Image3Title, (l) => l.solidityContent1Image3Description),
        ],
        shape: ProjectImageShape.landscape,
      ),
    ],
  ),
];
