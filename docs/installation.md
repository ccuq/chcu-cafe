# Installation sur iPhone et sur Mac

## Conditions indispensables

- Un compte Apple Developer payant (celui de CHCU Score), nécessaire pour iCloud.
- Le même compte iCloud sur l'iPhone et sur le Mac.

Il faut aussi un Mac avec Xcode 27 et [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`).

## Étapes

1. Générer et ouvrir le projet, à la racine du dépôt :

   ```sh
   export CHCUCAFE_TEAM=XXXXXXXXXX   # identifiant de l'équipe, visible sur developer.apple.com > Compte > Adhésion
   xcodegen
   open ChcuCafe.xcodeproj
   ```

   Sans `CHCUCAFE_TEAM`, choisir l'équipe de signature dans Xcode, onglet Signing & Capabilities.

2. Installer sur l'iPhone : le brancher, le choisir comme destination, Run. Activer le mode développeur sur l'iPhone si besoin.
3. Installer sur le Mac : choisir « My Mac » comme destination, Run, ou Product > Archive pour obtenir une appli à copier dans Applications.

`xcodegen` génère aussi `ChcuCafe/Info.plist` et `ChcuCafe/ChcuCafe.entitlements` (non suivis par git).

## iCloud

Au premier build avec la signature automatique, Xcode déclare l'identifiant `fr.chcu.chcucafe` et le conteneur `iCloud.fr.chcu.chcucafe` sur le compte développeur. Si le conteneur n'apparaît pas, l'ajouter dans Signing & Capabilities > iCloud > CloudKit.

En V1, l'appli est installée depuis Xcode : elle utilise l'environnement de développement de CloudKit. Le déploiement du schéma en production (CloudKit Console > Deploy Schema Changes) ne sera nécessaire que pour une diffusion par TestFlight ou l'App Store.
