# CHCU café

Appli iPhone et Mac pour garder la trace des cafés en grain testés avec la machine à café : fiche par café (torréfacteur, origine, photos du paquet, appréciation, note, commentaire), liste triable et filtrable, mêmes données des deux côtés grâce à iCloud.

## État

Version fonctionnelle sur iPhone et sur Mac : fiche complète, photos, tri, filtres et Réglages. Fonctions détaillées et évolutions prévues : [cahier des charges](docs/cahier-des-charges-v1.md).

## Démarrer

Suivre [docs/installation.md](docs/installation.md).

## Technique

Swift, SwiftUI et SwiftData synchronisé par CloudKit, une seule cible pour iOS 27 et macOS 27.

## Structure

- `project.yml` : description du projet Xcode, généré par [XcodeGen](https://github.com/yonaskolb/XcodeGen).
- `ChcuCafe/` : code SwiftUI, modèle SwiftData, String Catalog et assets.
- `design/` : source de l'icône.
- `docs/` : cahier des charges et installation.

## Licence

Le code source est disponible, mais pas pour un usage commercial :

- **code** : [PolyForm Noncommercial 1.0.0](LICENSE.md) ;
- **documentation et icône** : [CC BY-NC 4.0](LICENSE-docs.md).

Usage personnel, modification et partage sont libres dans ce cadre. Ce n'est donc pas un logiciel « open source » au sens de l'OSI, qui exclut les restrictions d'usage.
