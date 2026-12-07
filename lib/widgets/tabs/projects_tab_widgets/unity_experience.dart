import 'package:curriculum_web/widgets/tabs/projects_tab.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class UnityExperience extends StatelessWidget {
  final GlobalKey keyW;
  const UnityExperience({Key? key, required this.keyW}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ProjectTabSection(
        keyW: keyW,
        iconURL: 'assets/icons/unity.png',
        sectionTitle: AppLocalizations.of(context)!.unityName,
        listEntries: [
          Entry(
              title: AppLocalizations.of(context)!.unityContent8Title,
              description: AppLocalizations.of(context)!.unityContent8Subtitle,
              links: [
                CustomHref(
                    uri: Uri(
                      scheme: 'https',
                      host: 'www.informacion.es',
                      path:
                          '/alcoy/2023/05/17/juguetes-inteligencia-artificial-triciclos-tablets-87484422.html',
                    ),
                    text: AppLocalizations.of(context)!.unityContent8UrlText1)
              ],
              tecnologies:
                  AppLocalizations.of(context)!.unityContent8Tecnologies,
              images: [
                CustomImages(
                    'assets/photos/unity/trycicle/datos.jpeg',
                    AppLocalizations.of(context)!.unityContent8Image1Title,
                    AppLocalizations.of(context)!
                        .unityContent8Image1Description),
                CustomImages(
                    'assets/photos/unity/trycicle/triciclo.png',
                    AppLocalizations.of(context)!.unityContent8Image2Title,
                    AppLocalizations.of(context)!
                        .unityContent8Image2Description),
                CustomImages(
                    'assets/photos/unity/trycicle/triciclo_nieve.png',
                    AppLocalizations.of(context)!.unityContent8Image3Title,
                    AppLocalizations.of(context)!
                        .unityContent8Image3Description),
              ],
              imageSize: ProyectsTab.landscape),
          Entry(
              title: AppLocalizations.of(context)!.unityContent7Title,
              description: AppLocalizations.of(context)!.unityContent7Subtitle,
              links: [
                CustomHref(
                    uri: Uri(
                      scheme: 'https',
                      host:
                          'play.google.com', // path: 'store/apps/details',// queryParameters: queryParameters3
                    ),
                    text: AppLocalizations.of(context)!.unityContent7UrlText1)
              ],
              tecnologies:
                  AppLocalizations.of(context)!.unityContent7Tecnologies,
              images: [
                CustomImages(
                    'assets/photos/unity/intelect/preview_1.png',
                    AppLocalizations.of(context)!.unityContent7Image1Title,
                    AppLocalizations.of(context)!
                        .unityContent7Image1Description),
                CustomImages(
                    'assets/photos/unity/intelect/preview_2.png',
                    AppLocalizations.of(context)!.unityContent7Image2Title,
                    AppLocalizations.of(context)!
                        .unityContent7Image2Description),
                CustomImages(
                    'assets/photos/unity/intelect/preview_3.png',
                    AppLocalizations.of(context)!.unityContent7Image3Title,
                    AppLocalizations.of(context)!
                        .unityContent7Image3Description),
              ],
              imageSize: ProyectsTab.portrait),
          Entry(
              title: AppLocalizations.of(context)!.unityContent6Title,
              description: AppLocalizations.of(context)!.unityContent6Subtitle,
              links: [
                CustomHref(
                    uri: Uri(
                        scheme: 'https',
                        host: 'play.google.com',
                        path: 'store/apps/details',
                        queryParameters: {'id': 'com.laimprentacg.dulk'}),
                    text: AppLocalizations.of(context)!.unityContent6UrlText1)
              ],
              tecnologies:
                  AppLocalizations.of(context)!.unityContent6Tecnologies,
              images: [
                CustomImages(
                    'assets/photos/unity/dulk/preview_1.png',
                    AppLocalizations.of(context)!.unityContent6Image1Title,
                    AppLocalizations.of(context)!
                        .unityContent6Image1Description),
                CustomImages(
                    'assets/photos/unity/dulk/preview_2.png',
                    AppLocalizations.of(context)!.unityContent6Image2Title,
                    AppLocalizations.of(context)!
                        .unityContent6Image2Description),
                CustomImages(
                    'assets/photos/unity/dulk/preview_3.png',
                    AppLocalizations.of(context)!.unityContent6Image3Title,
                    AppLocalizations.of(context)!
                        .unityContent6Image3Description),
              ],
              imageSize: ProyectsTab.portrait),
          Entry(
            title: AppLocalizations.of(context)!.unityContent5Title,
            description: AppLocalizations.of(context)!.unityContent5Subtitle,
            links: const [],
            tecnologies: AppLocalizations.of(context)!.unityContent5Tecnologies,
            images: [
              CustomImages(
                  'assets/photos/unity/app_emotions/preview_3.png',
                  AppLocalizations.of(context)!.unityContent5Image1Title,
                  AppLocalizations.of(context)!.unityContent5Image1Description),
              CustomImages(
                  'assets/photos/unity/app_emotions/preview_1.png',
                  AppLocalizations.of(context)!.unityContent5Image2Title,
                  AppLocalizations.of(context)!.unityContent5Image2Description),
              CustomImages(
                  'assets/photos/unity/app_emotions/preview_2.png',
                  AppLocalizations.of(context)!.unityContent5Image3Title,
                  AppLocalizations.of(context)!.unityContent5Image3Description),
            ],
            imageSize: ProyectsTab.landscape,
          ),
          Entry(
              title: AppLocalizations.of(context)!.unityContent4Title,
              description: AppLocalizations.of(context)!.unityContent4Subtitle,
              links: [
                CustomHref(
                    uri: Uri.parse('https://youtu.be/8xoEKQhVNn0'),
                    text: AppLocalizations.of(context)!.unityContent4UrlText1),
                CustomHref(
                    uri: Uri(
                        scheme: 'https',
                        host: 'play.google.com',
                        path: 'store/apps/details',
                        queryParameters: {'id': 'com.j3.ClipAR'}),
                    text: AppLocalizations.of(context)!.unityContent4UrlText2)
              ],
              tecnologies:
                  AppLocalizations.of(context)!.unityContent4Tecnologies,
              images: [
                CustomImages(
                    'assets/photos/unity/clips_ar/preview_2.png',
                    AppLocalizations.of(context)!.unityContent4Image1Title,
                    AppLocalizations.of(context)!
                        .unityContent4Image1Description),
                CustomImages(
                    'assets/photos/unity/clips_ar/preview_3.png',
                    AppLocalizations.of(context)!.unityContent4Image2Title,
                    AppLocalizations.of(context)!
                        .unityContent4Image2Description),
                CustomImages(
                    'assets/photos/unity/clips_ar/preview_1.png',
                    AppLocalizations.of(context)!.unityContent4Image3Title,
                    AppLocalizations.of(context)!
                        .unityContent4Image3Description),
              ],
              imageSize: ProyectsTab.portrait),
          Entry(
              title: AppLocalizations.of(context)!.unityContent3Title,
              description: AppLocalizations.of(context)!.unityContent3Subtitle,
              links: [
                CustomHref(
                    uri: Uri.parse(
                        'https://cadenaser.com/emisora/2020/01/06/radio_alicante/1578304065_069723.html'),
                    text: AppLocalizations.of(context)!.unityContent3UrlText1),
                CustomHref(
                    uri: Uri(
                        scheme: 'https',
                        host: 'www.youtube.com',
                        path: 'watch',
                        queryParameters: {'v': '7gP5xETRlEs'}),
                    text: AppLocalizations.of(context)!.unityContent3UrlText2)
              ],
              tecnologies:
                  AppLocalizations.of(context)!.unityContent3Tecnologies,
              images: [
                CustomImages(
                    'assets/photos/unity/unity_games_aiju/tambor.png',
                    AppLocalizations.of(context)!.unityContent3Image1Title,
                    AppLocalizations.of(context)!
                        .unityContent3Image1Description),
                CustomImages(
                    'assets/photos/unity/unity_games_aiju/puzzles_2D.png',
                    AppLocalizations.of(context)!.unityContent3Image2Title,
                    AppLocalizations.of(context)!
                        .unityContent3Image2Description),
                CustomImages(
                    'assets/photos/unity/unity_games_aiju/baby_susu.png',
                    AppLocalizations.of(context)!.unityContent3Image3Title,
                    AppLocalizations.of(context)!
                        .unityContent3Image3Description),
                CustomImages(
                    'assets/photos/unity/unity_games_aiju/bike.png',
                    AppLocalizations.of(context)!.unityContent3Image4Title,
                    AppLocalizations.of(context)!
                        .unityContent3Image4Description),
                CustomImages(
                    'assets/photos/unity/unity_games_aiju/emotions.png',
                    AppLocalizations.of(context)!.unityContent3Image5Title,
                    AppLocalizations.of(context)!
                        .unityContent3Image5Description),
                CustomImages(
                    'assets/photos/unity/unity_games_aiju/paola_reina.png',
                    AppLocalizations.of(context)!.unityContent3Image6Title,
                    AppLocalizations.of(context)!
                        .unityContent3Image6Description),
                CustomImages(
                    'assets/photos/unity/unity_games_aiju/puzzles_3D.png',
                    AppLocalizations.of(context)!.unityContent3Image7Title,
                    AppLocalizations.of(context)!
                        .unityContent3Image7Description),
                CustomImages(
                    'assets/photos/unity/unity_games_aiju/puzzles_3D_2.png',
                    AppLocalizations.of(context)!.unityContent3Image8Title,
                    AppLocalizations.of(context)!
                        .unityContent3Image8Description),
                CustomImages(
                    'assets/photos/unity/unity_games_aiju/tambor_v2.png',
                    AppLocalizations.of(context)!.unityContent3Image9Title,
                    AppLocalizations.of(context)!
                        .unityContent3Image9Description),
              ],
              imageSize: ProyectsTab.landscape),
          Entry(
              title: AppLocalizations.of(context)!.unityContent2Title,
              description: AppLocalizations.of(context)!.unityContent2Subtitle,
              links: [
                CustomHref(
                    uri: Uri.parse(
                        'https://www.youtube.com/watch?v=kjnKK92kBfw'),
                    text: AppLocalizations.of(context)!.unityContent2UrlText1),
                CustomHref(
                    uri: Uri(
                        scheme: 'https',
                        host: 'play.google.com',
                        path: 'store/apps/details',
                        queryParameters: {'id': 'com.j3.samtsudoe'}),
                    text: AppLocalizations.of(context)!.unityContent2UrlText2)
              ],
              tecnologies:
                  AppLocalizations.of(context)!.unityContent2Tecnologies,
              images: [
                CustomImages(
                    'assets/photos/unity/samt_sudoe/preview_1.png',
                    AppLocalizations.of(context)!.unityContent2Image1Title,
                    AppLocalizations.of(context)!
                        .unityContent2Image1Description),
                CustomImages(
                    'assets/photos/unity/samt_sudoe/preview_2.png',
                    AppLocalizations.of(context)!.unityContent2Image2Title,
                    AppLocalizations.of(context)!
                        .unityContent2Image2Description),
                CustomImages(
                    'assets/photos/unity/samt_sudoe/preview_3.png',
                    AppLocalizations.of(context)!.unityContent2Image3Title,
                    AppLocalizations.of(context)!
                        .unityContent2Image3Description),
              ],
              imageSize: ProyectsTab.landscape),
          Entry(
              title: AppLocalizations.of(context)!.unityContent1Title,
              description: AppLocalizations.of(context)!.unityContent1Subtitle,
              links: [
                CustomHref(
                    uri: Uri(
                        scheme: 'https',
                        path: 'prezi.com/view/xvHj7gW5UaQEfnYatchS/'),
                    text: AppLocalizations.of(context)!.unityContent1UrlText1)
              ],
              tecnologies:
                  AppLocalizations.of(context)!.unityContent1Tecnologies,
              images: [
                CustomImages(
                    'assets/photos/unity/tranquill_app/preview_1.png',
                    AppLocalizations.of(context)!.unityContent1Image1Title,
                    AppLocalizations.of(context)!
                        .unityContent1Image1Description),
                CustomImages(
                    'assets/photos/unity/tranquill_app/preview_2.png',
                    AppLocalizations.of(context)!.unityContent1Image2Title,
                    AppLocalizations.of(context)!
                        .unityContent1Image2Description),
                CustomImages(
                    'assets/photos/unity/tranquill_app/preview_3.png',
                    AppLocalizations.of(context)!.unityContent1Image3Title,
                    AppLocalizations.of(context)!
                        .unityContent1Image3Description),
              ],
              imageSize: ProyectsTab.landscape)
        ]);
  }
}
