# CHCU café – cahier des charges V1

CHCU café (nom provisoire) garde la trace des cafés en grain testés avec la nouvelle machine, sur iPhone et sur Mac, avec les mêmes données des deux côtés grâce à iCloud.

Ce fichier est la version de référence du cahier des charges.

## Règles à respecter

- **Appli Mac native** : une seule cible multiplateforme, pas une appli iPad sur Mac.
- **Modèle compatible CloudKit** : champs facultatifs ou avec valeur par défaut, pas de contrainte d'unicité.
- **Fonctionnement hors connexion** : sans réseau ou sans iCloud, l'appli continue en local.
- **Textes dans le String Catalog** : interface en français, traduisible plus tard.
- **Pas d'émojis** : les visages sont dessinés pour l'appli.
- **Seul le nom du café est obligatoire** : tout le reste peut être complété plus tard.

## Choix techniques

- Plateformes : iPhone (iOS 27) et Mac (macOS 27), écosystème Apple uniquement.
- Technique : Swift et SwiftUI.
- Données : SwiftData, synchronisées par CloudKit dans la base privée iCloud de l'utilisateur.
- Compte : Apple Developer Program payant (celui de CHCU Score), nécessaire pour iCloud.
- Identifiant d'appli : `fr.chcu.chcucafe` ; conteneur iCloud : `iCloud.fr.chcu.chcucafe`.
- Dépôt GitHub : `ccuq/chcu-cafe`. Licences : PolyForm Noncommercial 1.0.0 pour le code, CC BY-NC 4.0 pour la documentation et l'icône.
- Installation sur ses propres appareils via Xcode, sans publication sur l'App Store en V1.

## Fiche café

- Création : bouton + de la liste, dans une feuille avec Annuler et Valider. Le café n'est enregistré qu'à la validation.
- Modification à tout moment, suppression après confirmation.

| Champ | Saisie | Remarques |
| --- | --- | --- |
| Nom | Texte | Obligatoire ; nom commercial du café |
| Torréfacteur | Texte avec suggestions | Valeurs déjà saisies proposées |
| Origine | Texte avec suggestions | Pays ou région, ou « Assemblage » |
| Torréfaction | Choix : claire, moyenne, foncée | |
| Type | Choix : arabica, robusta, mélange | |
| Décaféiné | Interrupteur oui / non | Non par défaut |
| Intensité | Nombre, et échelle du paquet en option | Ex. 8 sur 12 ; affichage « 8/12 » reporté |
| Photos recto et verso | Appareil photo ou Photos | Format portrait |
| Appréciation | Trois visages | Voir ci-dessous |
| Note | ½ à 5 étoiles, par demi-étoile | Voir ci-dessous |
| Commentaire | Texte libre multiligne | Impressions, réglages machine, etc. |
| Date d'ajout | Automatique | Non modifiable |

### Photos

- iPhone : appareil photo ou photothèque.
- Mac : Photos ou fichier, glisser-déposer, ou caméra de continuité de l'iPhone.
- Images réduites à 2048 px sur le grand côté et compressées avant enregistrement.
- Affichage en portrait (3:4), les paquets de 250 g étant plus hauts que larges.
- Appui sur une photo : plein écran avec zoom.

### Appréciation et note

Les deux sont indépendantes.

- Appréciation : trois visages, un seul actif, un nouvel appui le désélectionne : souriant en vert (à racheter), neutre en orange (bof), triste en rouge (à éviter).
- Note : appui sur la moitié gauche ou droite d'une étoile, ou glissement de gauche à droite. Un appui sur la note active remet à « non noté ».

## Liste, tri et filtres

- Chaque ligne : vignette du recto, nom, torréfacteur, origine, visage, étoiles. Un café sans appréciation ni note affiche un visage et une étoile grisés (0,0).
- Tri par nom, par origine (puis nom) ou par note (meilleure en premier, non notés à la fin). Dernier tri conservé.
- Filtres combinables, multi-valeurs : appréciation, torréfaction, origine, type, décaféiné (oui / non).
- Filtres actifs visibles en haut de liste, effaçables d'un appui.
- iPhone : liste puis fiche en plein écran.
- Mac : liste à gauche, fiche à droite, ⌘N pour un nouveau café, Suppr avec confirmation.

## Synchronisation et apparence

- Synchronisation automatique iPhone ↔ Mac par iCloud, photos comprises.
- iCloud indisponible : signalé dans les Réglages.
- Apparence automatique, claire ou sombre selon le système.

## Versions ultérieures

- Traduction de l'interface (anglais en premier).
- Plusieurs dégustations par café, avec réglages machine (mouture, dose, volume).
- Lecture du texte de l'emballage pour préremplir la fiche.
- Statistiques : origines et torréfacteurs préférés.
- Partage d'une fiche ou de la liste avec des proches.
- Recherche par nom dans la liste.
- Torréfaction plus fine (niveau moyenne-foncée).
- Fichier de sauvegarde exportable par le menu de partage, en complément d'iCloud.
- Affichage de l'intensité avec l'échelle du paquet (« 8/12 » ou « 8 »).
