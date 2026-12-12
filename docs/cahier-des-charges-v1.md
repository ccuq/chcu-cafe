# CHCU café – cahier des charges V1

Version de référence modifiable : doc Claude https://claude.ai/artifact/2bco66e4pQV7nPfYDEvTaU

CHCU café (nom provisoire) garde la trace des cafés en grain testés avec la nouvelle machine, sur iPhone et sur Mac, avec les mêmes données des deux côtés grâce à iCloud.

## Présentation et choix techniques
- Plateformes : iPhone (iOS 27) et Mac (macOS 27), écosystème Apple uniquement.
- Technique : Swift et SwiftUI, une seule cible multiplateforme produisant une appli Mac native (pas une appli iPad sur Mac).
- Données : SwiftData, synchronisées par CloudKit dans la base privée iCloud de l'utilisateur.
- Compte : Apple Developer Program payant déjà souscrit (celui de CHCU Score), nécessaire pour iCloud.
- Identifiant d'appli : fr.chcu.chcucafe ; conteneur iCloud : iCloud.fr.chcu.chcucafe.
- Code source sur le dépôt GitHub ccuq/chcu-cafe. Licences : PolyForm Noncommercial 1.0.0 pour le code, CC BY-NC 4.0 pour la documentation et l'icône.
- Installation sur ses propres appareils via Xcode, sans publication sur l'App Store en V1.

## Fiche café
Seul le nom est obligatoire ; tout le reste peut être complété plus tard. Création depuis la liste (bouton +) dans une feuille avec Annuler et Valider : le café n'est enregistré qu'à la validation, et le nom est alors obligatoire. Modification à tout moment, suppression après confirmation.

| Champ | Saisie | Remarques |
| --- | --- | --- |
| Nom | Texte, obligatoire | Nom commercial du café |
| Torréfacteur | Texte avec suggestions | Valeurs déjà saisies proposées |
| Origine | Texte avec suggestions | Pays ou région, ou « Assemblage » |
| Torréfaction | Choix : claire, moyenne, foncée | Facultatif |
| Type | Choix : arabica, robusta, mélange | Facultatif |
| Décaféiné | Interrupteur oui / non | Non par défaut |
| Intensité | Nombre, facultatif | Valeur du paquet, échelle du paquet en option |
| Photo recto | Appareil photo ou Photos | Facultative |
| Photo verso | Appareil photo ou Photos | Facultative |
| Appréciation | Trois visages | Voir ci-dessous |
| Note | ½ à 5 étoiles, par demi-étoile | Facultative |
| Commentaire | Texte libre multiligne | Impressions, réglages machine, etc. |
| Date d'ajout | Automatique | Non modifiable |

Photos :
- iPhone : appareil photo ou photothèque.
- Mac : Photos ou fichier, glisser-déposer, ou caméra de continuité de l'iPhone.
- Images réduites à 2048 px sur le grand côté et compressées avant enregistrement.
- Appui sur une photo : plein écran avec zoom.

## Appréciation et note
- Appréciation : trois visages, un seul actif, un nouvel appui le désélectionne : souriant en vert (à racheter), neutre en orange (bof), triste en rouge (à éviter).
- Visages en SF Symbols ou dessinés pour l'appli, pas d'émojis.
- Note : de ½ à 5 étoiles, par demi-étoile (appui sur la moitié gauche ou droite d'une étoile, ou glissement de gauche à droite) ; un appui sur la note active remet à « non noté ».
- Appréciation et note indépendantes et facultatives.

## Liste, tri et filtres
- Chaque ligne : vignette du recto, nom, torréfacteur, origine, visage, étoiles.
- Tri par nom, par origine (puis nom) ou par note (meilleure en premier, non notés à la fin). Dernier tri conservé.
- Filtres combinables, multi-valeurs : appréciation, torréfaction, origine, type, décaféiné (oui / non).
- Filtres actifs visibles en haut de liste, effaçables d'un appui.
- iPhone : liste puis fiche en plein écran. Mac : liste à gauche, fiche à droite, ⌘N pour un nouveau café, Suppr avec confirmation.

## Synchronisation, données et langue
- Synchronisation automatique iPhone ↔ Mac par iCloud, photos comprises ; fonctionnement hors connexion.
- iCloud indisponible : signalé dans les Réglages, l'appli continue en local.
- Modèle compatible CloudKit : champs facultatifs ou avec valeur par défaut, pas de contrainte d'unicité.
- Interface en français, textes dans un String Catalog pour traduction ultérieure.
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
