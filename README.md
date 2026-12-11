# CHCU café

Appli iPhone et Mac pour garder la trace des cafés en grain testés avec la machine à café : fiche par café (torréfacteur, origine, photos du paquet, appréciation, note, commentaire), liste triable et filtrable, mêmes données des deux côtés grâce à iCloud.

Le détail fonctionnel est dans [docs/cahier-des-charges-v1.md](docs/cahier-des-charges-v1.md).

## Technique

- Swift et SwiftUI, une seule cible multiplateforme (iOS 27 et macOS 27, appli Mac native).
- SwiftData, synchronisé par CloudKit dans la base privée iCloud de l'utilisateur.
- Identifiant d'appli `fr.chcu.chcucafe`, conteneur iCloud `iCloud.fr.chcu.chcucafe`.

## Structure

- `project.yml` : description du projet Xcode, généré par [XcodeGen](https://github.com/yonaskolb/XcodeGen).
- `ChcuCafe/` : code SwiftUI, modèle SwiftData, String Catalog et assets.
- `design/` : source de l'icône.
- `docs/` : cahier des charges et installation.

## Démarrer

```sh
brew install xcodegen
export CHCUCAFE_TEAM=XXXXXXXXXX   # identifiant de l'équipe Apple Developer
xcodegen
open ChcuCafe.xcodeproj
```

Détail dans [docs/installation.md](docs/installation.md).

## État

Version fonctionnelle sur iPhone et sur Mac : fiche café complète (saisie, photos recto et verso, appréciation, note par demi-étoile, suppression), liste avec tri et filtres, Réglages (état d'iCloud). L'affichage de l'intensité sous la forme « 8/12 » est prévu dans une version ultérieure.

## Licence

Le code source est disponible, mais pas pour un usage commercial :

- **code** : [PolyForm Noncommercial 1.0.0](LICENSE.md) ;
- **documentation et icône** : [CC BY-NC 4.0](LICENSE-docs.md).

Usage personnel, modification et partage sont libres dans ce cadre. Ce n'est donc pas un logiciel « open source » au sens de l'OSI, qui exclut les restrictions d'usage.
