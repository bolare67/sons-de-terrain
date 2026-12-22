// ─── Réglages de la page ───
const SITE = {
  titre: "Les murmures du terroir",
  intro: "Récits, savoir-faire et ambiances du terroir.",
  credit: "Version d'essai : fiches fictives et voix de synthèse."
};

// ─── Un bloc { ... } par enregistrement ───
// id : unique, sans espace ni accent (il sert au lien de partage)
// photo : facultative, image JPG, PNG ou WebP placée dans le dossier photos/
const SONS = [
  { id: "peche", fichier: "audio/exemple-1.m4a", photo: "photos/exemple.svg", titre: "Récit de pêche",
    theme: "Récits", lieu: "Village A", langue: "Wolof", date: "2026", duree: "0:06",
    description: "Un pêcheur raconte une sortie en mer.",
    transcription: "Ceci est un extrait de démonstration. Ici, un pêcheur raconterait une sortie en mer." },
  { id: "poterie", fichier: "audio/exemple-2.m4a", titre: "Les gestes de la potière",
    theme: "Savoir-faire", lieu: "Village B", langue: "Pulaar", date: "2026", duree: "0:06",
    description: "La préparation de l'argile, expliquée pendant le travail.",
    transcription: "Ceci est un extrait de démonstration. Ici, une potière expliquerait la préparation de l'argile." },
  { id: "marche", fichier: "audio/exemple-3.m4a", titre: "Matin de marché",
    theme: "Ambiances", lieu: "Village A", langue: "Français", date: "2025", duree: "0:06",
    description: "L'installation des étals au lever du jour.",
    transcription: "" },
  { id: "fondation", fichier: "audio/exemple-4.m4a", titre: "La fondation du village",
    theme: "Récits", lieu: "Village C", langue: "Wolof", date: "2025", duree: "0:06",
    description: "Une ancienne transmet l'histoire des premières familles.",
    transcription: "Ceci est un extrait de démonstration. Ici, une ancienne raconterait la fondation du village." },
  { id: "la-terre-hope-or-not", fichier: "audio/Agriculteur.m4a", photo: "", titre: "La terre hope or not",
    theme: "Savoir-faire", lieu: "Youtou", langue: "Français", date: "2023", duree: "8:54",
    description: "L'agriculteur fait-elle toujours virvre son homme au mmoment où les jeunes sénégalais déserte.",
    transcription: "" },
  { id: "le-pastoralisme-en-danger", fichier: "audio/Berger.m4a", photo: "photos/Berger.jpeg", titre: "Le pastoralisme en danger",
    theme: "Récits", lieu: "Podor", langue: "Français", date: "2022", duree: "3:21",
    description: "Le pastoralisme au Sénégal  [Début de la mise en surbrillance] est un système d'élevage extensif et mobile — souvent transhumant — qui structure l'économie rurale, la sécurité alimentaire et l'occupation des espace",
    transcription: "" }
];
