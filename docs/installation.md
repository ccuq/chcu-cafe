# Installation sur iPhone et sur Mac

Prérequis : un Mac avec Xcode 27, le compte Apple Developer payant (celui de CHCU Score) et [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`).

## Générer et ouvrir le projet

```sh
export CHCUCAFE_TEAM=XXXXXXXXXX   # identifiant de l'équipe, visible sur developer.apple.com > Compte > Adhésion
xcodegen
open ChcuCafe.xcodeproj
```

Sans la variable `CHCUCAFE_TEAM`, l'équipe de signature est vide : on la choisit alors dans Xcode, onglet Signing & Capabilities.

`xcodegen` génère aussi `ChcuCafe/Info.plist` et `ChcuCafe/ChcuCafe.entitlements` (non suivis par git).

## iCloud

Au premier build avec la signature automatique, Xcode déclare l'identifiant `fr.chcu.chcucafe` et le conteneur `iCloud.fr.chcu.chcucafe` sur le compte développeur. Si le conteneur n'apparaît pas, l'ajouter dans Signing & Capabilities > iCloud > CloudKit.

En V1, l'appli est installée depuis Xcode : elle utilise l'environnement de développement de CloudKit. Le déploiement du schéma en production (CloudKit Console > Deploy Schema Changes) ne sera nécessaire que pour une diffusion par TestFlight ou l'App Store.

## Installer

- iPhone : brancher l'iPhone, le choisir comme destination, Run. Activer le mode développeur sur l'iPhone si besoin.
- Mac : choisir « My Mac » comme destination, Run, ou Product > Archive pour obtenir une appli à copier dans Applications.

Les deux appareils doivent être connectés au même compte iCloud.
