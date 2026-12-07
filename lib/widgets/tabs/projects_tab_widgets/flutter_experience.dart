import 'package:curriculum_web/widgets/tabs/projects_tab.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class FlutterExperience extends StatelessWidget {
  final GlobalKey keyW;
  const FlutterExperience({Key? key, required this.keyW}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ProjectTabSection(
        keyW: keyW,
        iconURL: 'assets/icons/flutter.png',
        sectionTitle: AppLocalizations.of(context)!.flutterName,
        listEntries: [
          Entry(
            title: AppLocalizations.of(context)!.flutterContent5Title,
            description: AppLocalizations.of(context)!.flutterContent5Subtitle,
            links: [
              CustomHref(
                  uri: Uri(
                      scheme: 'https', host: 'playinmertech.com', path: '/'),
                  text: "Portal Inmertech"),
            ],
            tecnologies:
                AppLocalizations.of(context)!.flutterContent5Tecnologies,
            images: [
              CustomImages(
                  'assets/photos/flutter/inmertech/0_login.png',
                  AppLocalizations.of(context)!.flutterContent5Image1Title,
                  AppLocalizations.of(context)!
                      .flutterContent5Image1Description),
              CustomImages(
                  'assets/photos/flutter/inmertech/1_portal_page.png',
                  AppLocalizations.of(context)!.flutterContent5Image2Title,
                  AppLocalizations.of(context)!
                      .flutterContent5Image2Description),
              CustomImages(
                  'assets/photos/flutter/inmertech/2_game_detail.png',
                  AppLocalizations.of(context)!.flutterContent5Image3Title,
                  AppLocalizations.of(context)!
                      .flutterContent5Image3Description),
              CustomImages(
                  'assets/photos/flutter/inmertech/3_reporting_pdf.png',
                  AppLocalizations.of(context)!.flutterContent5Image4Title,
                  AppLocalizations.of(context)!
                      .flutterContent5Image4Description),
              CustomImages(
                  'assets/photos/flutter/inmertech/4_sim_preview.png',
                  AppLocalizations.of(context)!.flutterContent5Image5Title,
                  AppLocalizations.of(context)!
                      .flutterContent5Image5Description),
              CustomImages(
                  'assets/photos/flutter/inmertech/5_visual_novel_preview.png',
                  AppLocalizations.of(context)!.flutterContent5Image6Title,
                  AppLocalizations.of(context)!
                      .flutterContent5Image6Description),
              CustomImages(
                  'assets/photos/flutter/inmertech/6_decision_view.png',
                  AppLocalizations.of(context)!.flutterContent5Image7Title,
                  AppLocalizations.of(context)!
                      .flutterContent5Image7Description),
              CustomImages(
                  'assets/photos/flutter/inmertech/7_example_event.png',
                  AppLocalizations.of(context)!.flutterContent5Image8Title,
                  AppLocalizations.of(context)!
                      .flutterContent5Image8Description),
              CustomImages(
                  'assets/photos/flutter/inmertech/8_results_view.png',
                  AppLocalizations.of(context)!.flutterContent5Image9Title,
                  AppLocalizations.of(context)!
                      .flutterContent5Image9Description),
            ],
            imageSize: ProyectsTab.landscape,
          ),
          Entry(
            title: AppLocalizations.of(context)!.flutterContent4Title,
            description: AppLocalizations.of(context)!.flutterContent4Subtitle,
            links: [
              CustomHref(
                  uri: Uri(
                      scheme: 'https',
                      host: 'play.google.com',
                      path: '/store/apps/details',
                      queryParameters: {'id': 'com.petitc.es.app'}),
                  text: "Play Store"),
              CustomHref(
                  uri: Uri(
                    scheme: 'https',
                    host: 'apps.apple.com',
                    path: '/us/app/petit-your-pets-app/id1660540565',
                  ),
                  text: "App Store"),
            ],
            tecnologies:
                AppLocalizations.of(context)!.flutterContent4Tecnologies,
            images: [
              CustomImages(
                  'assets/photos/flutter/petit/sign_up.png',
                  AppLocalizations.of(context)!.flutterContent4Image1Title,
                  AppLocalizations.of(context)!
                      .flutterContent4Image1Description),
              CustomImages(
                  'assets/photos/flutter/petit/pincode.png',
                  AppLocalizations.of(context)!.flutterContent4Image2Title,
                  AppLocalizations.of(context)!
                      .flutterContent4Image2Description),
              CustomImages(
                  'assets/photos/flutter/petit/login.png',
                  AppLocalizations.of(context)!.flutterContent4Image3Title,
                  AppLocalizations.of(context)!
                      .flutterContent4Image3Description),
              CustomImages(
                  'assets/photos/flutter/petit/event.png',
                  AppLocalizations.of(context)!.flutterContent4Image4Title,
                  AppLocalizations.of(context)!
                      .flutterContent4Image4Description),
              CustomImages(
                  'assets/photos/flutter/petit/ranking.png',
                  AppLocalizations.of(context)!.flutterContent4Image5Title,
                  AppLocalizations.of(context)!
                      .flutterContent4Image5Description),
              CustomImages(
                  'assets/photos/flutter/petit/voting.png',
                  AppLocalizations.of(context)!.flutterContent4Image6Title,
                  AppLocalizations.of(context)!
                      .flutterContent4Image6Description),
              CustomImages(
                  'assets/photos/flutter/petit/chat_global.png',
                  AppLocalizations.of(context)!.flutterContent4Image7Title,
                  AppLocalizations.of(context)!
                      .flutterContent4Image7Description),
              CustomImages(
                  'assets/photos/flutter/petit/chat_group.png',
                  AppLocalizations.of(context)!.flutterContent4Image8Title,
                  AppLocalizations.of(context)!
                      .flutterContent4Image8Description),
              CustomImages(
                  'assets/photos/flutter/petit/chat_person.png',
                  AppLocalizations.of(context)!.flutterContent4Image9Title,
                  AppLocalizations.of(context)!
                      .flutterContent4Image9Description),
              CustomImages(
                  'assets/photos/flutter/petit/profile.png',
                  AppLocalizations.of(context)!.flutterContent4Image10Title,
                  AppLocalizations.of(context)!
                      .flutterContent4Image10Description),
              CustomImages(
                  'assets/photos/flutter/petit/edit_profile.png',
                  AppLocalizations.of(context)!.flutterContent4Image11Title,
                  AppLocalizations.of(context)!
                      .flutterContent4Image11Description),
              CustomImages(
                  'assets/photos/flutter/petit/settings.png',
                  AppLocalizations.of(context)!.flutterContent4Image12Title,
                  AppLocalizations.of(context)!
                      .flutterContent4Image12Description),
            ],
            imageSize: ProyectsTab.portrait,
          ),
          Entry(
            title: AppLocalizations.of(context)!.flutterContent3Title,
            description: AppLocalizations.of(context)!.flutterContent3Subtitle,
            links: const [],
            tecnologies: '',
            images: [
              CustomImages(
                  'assets/photos/flutter/web_curriculum/preview_1.png',
                  AppLocalizations.of(context)!.flutterContent3Image1Title,
                  AppLocalizations.of(context)!
                      .flutterContent3Image1Description),
              CustomImages(
                  'assets/photos/flutter/web_curriculum/preview_2.png',
                  AppLocalizations.of(context)!.flutterContent3Image2Title,
                  AppLocalizations.of(context)!
                      .flutterContent3Image2Description),
              CustomImages(
                  'assets/photos/flutter/web_curriculum/preview_3.png',
                  AppLocalizations.of(context)!.flutterContent3Image3Title,
                  AppLocalizations.of(context)!
                      .flutterContent3Image3Description),
            ],
            imageSize: ProyectsTab.landscape,
          ),
          Entry(
            title: AppLocalizations.of(context)!.flutterContent2Title,
            description: AppLocalizations.of(context)!.flutterContent2Subtitle,
            links: [
              CustomHref(
                  uri: Uri(
                    scheme: 'https',
                    host: 'www.aiju.es',
                    path:
                        '/2023/02/13/aiju-e-iti-trabajan-en-un-pasaporte-digital-para-juguetes-inteligentes-que-evitara-su-falsificacion-y-facilitara-su-reciclaje/',
                  ),
                  text: AppLocalizations.of(context)!.flutterContent2UrlText3),
              CustomHref(
                  uri: Uri(
                    scheme: 'https',
                    host: 'www.aiju.es',
                    path: '/proyectos/inteligencia-artificial-multisectorial/',
                  ),
                  text: AppLocalizations.of(context)!.flutterContent2UrlText2),
              CustomHref(
                  uri: Uri(
                    scheme: 'https',
                    host: 'www.aiju.es',
                    path: '/proyectos/cloud-api-sobre-inteligencia-artificial/',
                  ),
                  text: AppLocalizations.of(context)!.flutterContent2UrlText1),
            ],
            tecnologies:
                AppLocalizations.of(context)!.flutterContent2Tecnologies,
            images: [
              CustomImages(
                'assets/photos/flutter/aiju_platform/login.png',
                AppLocalizations.of(context)!.flutterContent2Image1Title,
                AppLocalizations.of(context)!.flutterContent2Image1Description,
              ),
              CustomImages(
                  'assets/photos/flutter/aiju_platform/init.png',
                  AppLocalizations.of(context)!.flutterContent2Image2Title,
                  AppLocalizations.of(context)!
                      .flutterContent2Image2Description),
              CustomImages(
                  'assets/photos/flutter/aiju_platform/init_2.png',
                  AppLocalizations.of(context)!.flutterContent2Image3Title,
                  AppLocalizations.of(context)!
                      .flutterContent2Image3Description),
              CustomImages(
                  'assets/photos/flutter/aiju_platform/chat_bot_detail.png',
                  AppLocalizations.of(context)!.flutterContent2Image4Title,
                  AppLocalizations.of(context)!
                      .flutterContent2Image4Description),
              CustomImages(
                  'assets/photos/flutter/aiju_platform/image_recognition.png',
                  AppLocalizations.of(context)!.flutterContent2Image5Title,
                  AppLocalizations.of(context)!
                      .flutterContent2Image5Description),
              CustomImages(
                  'assets/photos/flutter/aiju_platform/feeling_recognition.png',
                  AppLocalizations.of(context)!.flutterContent2Image6Title,
                  AppLocalizations.of(context)!
                      .flutterContent2Image6Description),
              CustomImages(
                  'assets/photos/flutter/aiju_platform/google_ai_recognition_2021.png',
                  AppLocalizations.of(context)!.flutterContent2Image7Title,
                  AppLocalizations.of(context)!
                      .flutterContent2Image7Description),
              CustomImages(
                  'assets/photos/flutter/aiju_platform/demo_info.png',
                  AppLocalizations.of(context)!.flutterContent2Image8Title,
                  AppLocalizations.of(context)!
                      .flutterContent2Image8Description),
              CustomImages(
                  'assets/photos/flutter/aiju_platform/proyect_structure.png',
                  AppLocalizations.of(context)!.flutterContent2Image9Title,
                  AppLocalizations.of(context)!
                      .flutterContent2Image9Description),
            ],
            imageSize: ProyectsTab.landscape,
          ),
          Entry(
            title: AppLocalizations.of(context)!.flutterContent1Title,
            description: AppLocalizations.of(context)!.flutterContent1Subtitle,
            links: [
              CustomHref(
                  uri: Uri(
                      scheme: 'https',
                      host: 'play.google.com',
                      path: '/store/apps/details',
                      queryParameters: {
                        'id': 'com.listnology.shoppinglist',
                        'hl': 'es_419',
                        'gl': 'US'
                      }),
                  //=US
                  text: AppLocalizations.of(context)!.flutterContent1UrlText1),
            ],
            tecnologies:
                AppLocalizations.of(context)!.flutterContent1Tecnologies,
            images: [
              CustomImages(
                  'assets/photos/flutter/listnology/shopping_list.png',
                  AppLocalizations.of(context)!.flutterContent1Image1Title,
                  AppLocalizations.of(context)!
                      .flutterContent1Image1Description),
              CustomImages(
                  'assets/photos/flutter/listnology/categories.png',
                  AppLocalizations.of(context)!.flutterContent1Image2Title,
                  AppLocalizations.of(context)!
                      .flutterContent1Image2Description),
              CustomImages(
                  'assets/photos/flutter/listnology/create_share.png',
                  AppLocalizations.of(context)!.flutterContent1Image3Title,
                  AppLocalizations.of(context)!
                      .flutterContent1Image3Description),
            ],
            imageSize: ProyectsTab.portrait,
          ),
        ]);
  }
}
