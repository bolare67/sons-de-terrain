// ─── Réglages de la page ───
const SITE = {
  titre: "Les murmures du terroir",
  intro: "Récits, savoir-faire et ambiances du terroir.",
  credit: "Les quatre premières fiches sont des exemples fictifs. Photos d'illustration, sans lien avec les personnes et les lieux cités."
};

// ─── Un bloc { ... } par enregistrement ───
// id : unique, sans espace ni accent (il sert au lien de partage)
// photo : facultative, image JPG, PNG ou WebP placée dans le dossier photos/
const SONS = [
  { id: "peche", fichier: "audio/exemple-1.m4a", photo: "photos/pirogue.jpg", titre: "Récit de pêche",
    theme: "Récits", lieu: "Village A", langue: "Wolof", date: "2026", duree: "0:06",
    description: "Un pêcheur raconte une sortie en mer.",
    transcription: "Ceci est un extrait de démonstration. Ici, un pêcheur raconterait une sortie en mer." },
  { id: "poterie", fichier: "audio/exemple-2.m4a", photo: "photos/poterie.jpg", titre: "Les gestes de la potière",
    theme: "Savoir-faire", lieu: "Village B", langue: "Pulaar", date: "2026", duree: "0:06",
    description: "La préparation de l'argile, expliquée pendant le travail.",
    transcription: "Ceci est un extrait de démonstration. Ici, une potière expliquerait la préparation de l'argile." },
  { id: "marche", fichier: "audio/exemple-3.m4a", photo: "photos/marche.jpg", titre: "Matin de marché",
    theme: "Ambiances", lieu: "Village A", langue: "Français", date: "2025", duree: "0:06",
    description: "L'installation des étals au lever du jour.",
    transcription: "" },
  { id: "fondation", fichier: "audio/exemple-4.m4a", photo: "photos/baobab.jpg", titre: "La fondation du village",
    theme: "Récits", lieu: "Village C", langue: "Wolof", date: "2025", duree: "0:06",
    description: "Une ancienne transmet l'histoire des premières familles.",
    transcription: "Ceci est un extrait de démonstration. Ici, une ancienne raconterait la fondation du village." },
  { id: "la-terre-hope-or-not", fichier: "audio/Agriculteur.m4a", photo: "photos/riziere.jpg", titre: "La terre hope or not",
    theme: "Savoir-faire", lieu: "Youtou", langue: "Français", date: "2023", duree: "8:54",
    description: "L'agriculture fait-elle toujours vivre son homme, au moment où les jeunes Sénégalais désertent ?",
    transcription: "" },
  { id: "le-pastoralisme-en-danger", fichier: "audio/Berger.m4a", photo: "photos/troupeau.jpg", titre: "Le pastoralisme en danger",
    theme: "Récits", lieu: "Podor", langue: "Français", date: "2022", duree: "3:21",
    description: "Au Sénégal, le pastoralisme est un élevage extensif et mobile, souvent transhumant, essentiel à l'économie rurale et à la sécurité alimentaire.",
    transcription: "" }
];
