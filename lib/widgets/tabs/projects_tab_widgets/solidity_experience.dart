import 'package:curriculum_web/widgets/tabs/projects_tab.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class SolidityExperience extends StatelessWidget {
  final GlobalKey keyW;
  const SolidityExperience({Key? key, required this.keyW}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ProjectTabSection(
        keyW: keyW,
        iconURL: 'assets/icons/solidity.png',
        sectionTitle: AppLocalizations.of(context)!.solidityName,
        listEntries: [
          Entry(
            title: AppLocalizations.of(context)!.solidityContent1Title,
            description: AppLocalizations.of(context)!.solidityContent1Subtitle,
            links: const [],
            tecnologies:
                AppLocalizations.of(context)!.solidityContent1Tecnologies,
            images: [
              CustomImages(
                  'assets/photos/solidity/fuguland/fugus.png',
                  AppLocalizations.of(context)!.solidityContent1Image1Title,
                  AppLocalizations.of(context)!
                      .solidityContent1Image1Description),
              CustomImages(
                  'assets/photos/solidity/fuguland/whitepaper_pvp.png',
                  AppLocalizations.of(context)!.solidityContent1Image2Title,
                  AppLocalizations.of(context)!
                      .solidityContent1Image2Description),
              CustomImages(
                  'assets/photos/solidity/fuguland/contract.png',
                  AppLocalizations.of(context)!.solidityContent1Image3Title,
                  AppLocalizations.of(context)!
                      .solidityContent1Image3Description),
            ],
            imageSize: ProyectsTab.landscape,
          ),
        ]);
  }
}
