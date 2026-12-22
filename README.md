# Les murmures du terroir

Page web statique avec lecteur audio. Aucune installation : ouvrir `index.html`.

## Ajouter un enregistrement
1. Copier le fichier (MP3 ou M4A) dans `audio/` et, si besoin, sa photo (JPG, PNG ou WebP) dans `photos/`.
   Avec le même nom que le son, la photo est proposée automatiquement.
2. Double-cliquer sur `ajouter-sons.command` (Mac, avec Python 3) et répondre aux questions.
3. Envoyer sur GitHub les nouveaux fichiers audio, les photos **et** `sons.js`.

Pour corriger ou supprimer une fiche, modifier directement `sons.js`.

Le titre, l'introduction et les crédits se règlent en haut de `sons.js`.

## Publier avec GitHub Pages
1. Créer un dépôt et y envoyer le contenu de ce dossier (`index.html` à la racine).
2. Settings > Pages > Deploy from a branch > `main` > `/ (root)` > Save.
3. La page apparaît à l'adresse `https://IDENTIFIANT.github.io/NOM-DU-DEPOT/`.

## Avant de publier de vrais enregistrements
Tout fichier publié est téléchargeable, et reste dans l'historique Git même après suppression.
Vérifier l'accord des personnes pour une diffusion en ligne et retirer les informations sensibles.
Une photo prise au téléphone peut contenir sa position GPS : la retirer avant publication.
